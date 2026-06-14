-- Incremental, transactional auto-update for tree-sitter-manager parsers.
--
-- The plugin records no installed-version metadata, so its own update is an
-- unconditional remove + reinstall of *everything*. Instead we snapshot the
-- pinned revisions ourselves and rebuild only the installed parsers whose
-- revision actually moved -- typically after the plugin (and its repos.lua) is
-- updated via :Lazy.
--
-- `tsm_revisions.json` (in stdpath("state")) is our source of truth for the
-- revision each *installed* parser is at. An entry is advanced only once that
-- lang has actually rebuilt, so a failed install is retried next launch rather
-- than being recorded as done.
--
-- We build on the plugin's undocumented internals, so the contract is asserted
-- up front and fails loudly (rather than silently no-op'ing, or removing
-- parsers it can no longer reinstall) if a plugin update changes the surface.

local M = {}

-- Internal API surface we depend on: module -> { field = expected_type }.
local CONTRACT = {
  ["tree-sitter-manager.util"] = { is_installed = "function", get_repo_info = "function" },
  ["tree-sitter-manager.config"] = { languages = "table", effective_repos = "table", cfg = "table" },
  ["tree-sitter-manager.installer"] = { remove = "function", install = "function" },
}
local MARKER = vim.fs.joinpath(vim.fn.stdpath "state", "tsm_revisions.json")

-- Returns a list of human-readable problems; empty == contract intact.
local function check()
  local problems = {}
  for modname, fields in pairs(CONTRACT) do
    local ok, mod = pcall(require, modname)
    if not ok then
      problems[#problems + 1] = ("require('%s') failed"):format(modname)
    else
      for field, want in pairs(fields) do
        local got = type(mod[field])
        if got ~= want then
          problems[#problems + 1] = ("%s.%s: want %s, got %s"):format(modname, field, want, got)
        end
      end
    end
  end
  return problems
end

local function fail(problems)
  vim.notify(
    "tree-sitter-manager: built-in API changed -- parser auto-update disabled.\n  "
      .. table.concat(problems, "\n  "),
    vim.log.levels.ERROR
  )
end

local function installed()
  local util, cfg = require "tree-sitter-manager.util", require "tree-sitter-manager.config"
  return vim.tbl_filter(function(l) return util.is_installed(l) == true end, cfg.languages)
end

-- lang -> pinned revision marker, for every known language.
local function revisions()
  local util, cfg = require "tree-sitter-manager.util", require "tree-sitter-manager.config"
  local map = {}
  for _, lang in ipairs(cfg.languages) do
    local info = util.get_repo_info(lang)
    if info then map[lang] = info.revision or (info.branch and "branch:" .. info.branch) or "url" end
  end
  return map
end

local function read_marker()
  if not vim.uv.fs_stat(MARKER) then return {} end
  local ok, decoded = pcall(vim.json.decode, table.concat(vim.fn.readfile(MARKER), "\n"))
  return (ok and type(decoded) == "table") and decoded or {}
end

-- Shallow flat-map equality (lang -> revision string).
local function same(a, b)
  for k, v in pairs(a) do if b[k] ~= v then return false end end
  for k, v in pairs(b) do if a[k] ~= v then return false end end
  return true
end

-- Persist, pruned to what's actually installed right now so the file stays an
-- honest reflection of the installed set (no stale ghost entries). `langs` lets
-- a caller that already computed the installed set avoid a redundant fs sweep.
local function save(map, langs)
  local set = {}
  for _, l in ipairs(langs or installed()) do set[l] = true end
  local pruned = {}
  for l, rev in pairs(map) do
    if set[l] then pruned[l] = rev end
  end
  if same(read_marker(), pruned) then return end -- unchanged; skip the rewrite
  vim.fn.writefile({ vim.json.encode(pruned) }, MARKER)
end

-- Rebuild `langs`; invoke on_done(succeeded) with the langs that actually built.
local function reinstall(langs, on_done)
  on_done = on_done or function() end
  local problems = check()
  if #problems > 0 then
    fail(problems) -- never touch parsers on a broken contract
    return on_done {}
  end
  local cfg, installer = require "tree-sitter-manager.config", require "tree-sitter-manager.installer"
  -- Restrict to langs installer.install will actually build. A dropped repo
  -- entry or an assume_installed lang is silently skipped (no callback fired),
  -- so removing it would delete a parser we can't rebuild, and counting it would
  -- stall on_done forever (pending never reaching zero).
  local build = vim.tbl_filter(function(l)
    return cfg.effective_repos[l] ~= nil and not vim.list_contains(cfg.cfg.assume_installed or {}, l)
  end, langs)
  if #build == 0 then return on_done {} end

  vim.notify(("tree-sitter-manager: updating %d parsers: %s"):format(#build, table.concat(build, " ")))
  local pending, succeeded = #build, {}
  for _, lang in ipairs(build) do
    installer.remove { lang }
    installer.install({ lang }, function(out) -- no_deps -> one callback per lang
      if out.ok then succeeded[#succeeded + 1] = lang end
      pending = pending - 1
      if pending == 0 then on_done(succeeded) end
    end, true)
  end
end

-- Force-rebuild every installed parser, advancing the marker for successes.
function M.update_all()
  local want = revisions()
  reinstall(installed(), function(succeeded)
    local marker = read_marker()
    for _, lang in ipairs(succeeded) do
      marker[lang] = want[lang]
    end
    save(marker)
  end)
end

function M.setup()
  vim.api.nvim_create_user_command("TSUpdateAll", M.update_all, {
    desc = "Force-rebuild all installed treesitter parsers",
  })

  vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("tsm_auto_update", { clear = true }),
    once = true,
    callback = function()
      vim.defer_fn(function()
        local problems = check()
        if #problems > 0 then return fail(problems) end -- fail fast, every launch

        local want, langs, prev = revisions(), installed(), read_marker()

        -- Adopt installed-but-untracked parsers at their current revision (no
        -- rebuild): first run, or anything added via :TSInstall since last launch.
        for _, lang in ipairs(langs) do
          if prev[lang] == nil then prev[lang] = want[lang] end
        end

        local stale = vim.tbl_filter(function(l) return want[l] ~= prev[l] end, langs)
        if #stale == 0 then return save(prev, langs) end -- persist adoptions/baseline

        reinstall(stale, function(succeeded)
          for _, lang in ipairs(succeeded) do
            prev[lang] = want[lang]
          end
          save(prev) -- failed langs keep their old revision -> retried next launch
        end)
      end, 2000)
    end,
  })
end

return M
