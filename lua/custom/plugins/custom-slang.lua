-- Browse and search the whole design (needs slang-server 0.3 or newer)
vim.g.slang_server_config = {
  -- Space is the leader key, so use Tab to expand and collapse
  navigation = {
    hierarchy = { keymaps = { toggle = '<Tab>' } },
    cells = { keymaps = { toggle = '<Tab>' } },
  },
}

vim.pack.add {
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/hudson-trading/slang-server.nvim',
}

vim.keymap.set('n', '<leader>vh', '<cmd>SlangServer hierarchy<CR>', { desc = 'Verilog [H]ierarchy' })
vim.keymap.set('n', '<leader>vs', '<cmd>SlangServer searchHierarchy<CR>', { desc = 'Verilog [S]earch design' })
