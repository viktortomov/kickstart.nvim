--
-- NOTE: Custom Options
--

-- Show relative line numbers:
vim.opt.relativenumber = true

vim.g.filetype_v = 'verilog'
require('plenary.path').path.home = vim.fn.expand '~' -- use the same home folder as Neovim
