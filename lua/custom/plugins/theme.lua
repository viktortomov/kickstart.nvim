-- Rosé Pine theme
vim.pack.add {
  { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
}

require('rose-pine').setup { dark_variant = 'moon' }
vim.cmd.colorscheme 'rose-pine'

vim.keymap.set('n', '<leader>tl', function()
  vim.o.background = vim.o.background == 'dark' and 'light' or 'dark'
end, { desc = '[T]oggle [L]ight/dark theme' })
