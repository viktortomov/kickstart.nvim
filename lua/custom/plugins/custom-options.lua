--
-- NOTE: Custom Options
--

-- Show relative line numbers:
vim.opt.relativenumber = true

vim.g.filetype_v = 'verilog'
require('plenary.path').path.home = vim.fn.expand '~' -- use the same home folder as Neovim

vim.keymap.set('n', '<leader>td', function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end, { desc = '[T]oggle [D]iagnostics' })
