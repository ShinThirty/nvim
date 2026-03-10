local ai = require "mini.ai"

ai.setup {
  custom_textobjects = {
    -- Entire buffer (replaces vim-textobj-entire)
    e = function(ai_type)
      local buf = vim.api.nvim_get_current_buf()
      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      local n_lines = #lines
      if n_lines == 0 then return end

      local first, last = 1, n_lines

      -- "inner" excludes leading/trailing blank lines
      if ai_type == "i" then
        while first <= n_lines and lines[first]:match "^%s*$" do
          first = first + 1
        end
        while last >= 1 and lines[last]:match "^%s*$" do
          last = last - 1
        end
        if first > last then return end
      end

      return {
        from = { line = first, col = 1 },
        to = { line = last, col = lines[last]:len() },
      }
    end,

    -- Indent textobject (replaces vim-textobj-indent)
    i = function(ai_type)
      local buf = vim.api.nvim_get_current_buf()
      local cursor = vim.api.nvim_win_get_cursor(0)
      local cur_line = cursor[1]
      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      local n_lines = #lines

      if lines[cur_line]:match "^%s*$" then return end

      local indent_len = #(lines[cur_line]:match "^(%s*)")
      local first, last = cur_line, cur_line

      while first > 1 do
        local prev = lines[first - 1]
        if prev:match "^%s*$" or #(prev:match "^(%s*)") >= indent_len then
          first = first - 1
        else
          break
        end
      end

      while last < n_lines do
        local next_line = lines[last + 1]
        if next_line:match "^%s*$" or #(next_line:match "^(%s*)") >= indent_len then
          last = last + 1
        else
          break
        end
      end

      -- "inner" trims trailing blank lines
      if ai_type == "i" then
        while last > first and lines[last]:match "^%s*$" do
          last = last - 1
        end
      end

      return {
        from = { line = first, col = 1 },
        to = { line = last, col = lines[last]:len() },
      }
    end,

    -- Argument/parameter (replaces vim-textobj-parameter with 'a' mapping)
    a = ai.gen_spec.argument { brackets = { "%b()", "%b[]", "%b{}" } },
  },
}
