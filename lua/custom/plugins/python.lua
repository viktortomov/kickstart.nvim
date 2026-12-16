-- Python: error checking and completion (ty, ruff), and Space r to run the current file
vim.lsp.enable { 'ty', 'ruff' }

-- Use the project's .venv if it has one, otherwise the Python on your PATH
local function python()
  local win = vim.fn.has 'win32' == 1
  local venv = vim.fs.find('.venv', { upward = true, type = 'directory', path = vim.fn.expand '%:p:h' })[1]
  local exe = venv and venv .. (win and '/Scripts/python.exe' or '/bin/python')
  if exe and vim.fn.executable(exe) == 1 then return exe end
  return win and 'python' or 'python3'
end

local output -- buffer that shows the last run

vim.keymap.set('n', '<leader>r', function()
  if vim.bo.filetype ~= 'python' then return vim.notify('This is not a Python file', vim.log.levels.WARN) end
  vim.cmd.update() -- save first
  local file, exe = vim.fn.expand '%:p', python()
  if vim.fn.executable(exe) == 0 then return vim.notify(exe .. ' was not found', vim.log.levels.ERROR) end
  if output and vim.api.nvim_buf_is_valid(output) then vim.api.nvim_buf_delete(output, { force = true }) end
  vim.cmd 'botright 15new'
  output = vim.api.nvim_get_current_buf()
  vim.fn.jobstart({ exe, file }, { term = true, cwd = vim.fs.dirname(file) })
  vim.cmd.startinsert()
end, { desc = '[R]un Python file' })

