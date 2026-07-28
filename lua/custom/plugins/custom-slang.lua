---Because most plugins are hosted on GitHub, you can use the helper
---function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
   -- gh 'hudson-trading/slang-server.nvim',
    gh 'MunifTanjim/nui.nvim',
  }

