-- Autocommands

-- Mark help buffers as listed so they're treated consistently
vim.api.nvim_create_autocmd("BufWinEnter", {
  pattern = "*.txt",
  callback = function()
    if vim.bo.filetype == "help" then
      vim.bo.buflisted = true
    end
  end,
})

-- Same for startify
vim.api.nvim_create_autocmd("FileType", {
  pattern = "startify",
  callback = function()
    vim.opt_local.buflisted = true
  end,
})

-- Disable comment insertion for select languages
-- Note: Not using formatoptions because I *do* want block comments to be inserted
vim.api.nvim_create_autocmd(
  { 'FileType' },
  {
    pattern = { 'c', 'cpp'},
    command = 'setlocal comments-=:// comments+=f://',
  }
)
vim.api.nvim_create_autocmd(
  { 'FileType' },
  {
    pattern = { 'lua' },
    command = 'setlocal comments-=:-- comments+=f:--',
  }
)

-- Exit insert mode when leaving a window
vim.api.nvim_create_autocmd(
  { 'WinLeave' },
  { command = 'stopinsert' }
)
