-- Markdown: formatted view in the editor, preview in the browser, auto-fix with Space f
vim.pack.add {
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  'https://github.com/brianhuster/live-preview.nvim',
}

require('conform').formatters_by_ft.markdown = { 'markdownlint-cli2' }

vim.keymap.set('n', '<leader>mv', '<cmd>RenderMarkdown toggle<CR>', { desc = '[M]arkdown [V]iew on/off' })
vim.keymap.set('n', '<leader>mp', '<cmd>LivePreview start<CR>', { desc = '[M]arkdown [P]review in browser' })
