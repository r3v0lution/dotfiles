-- Loaded before plugins. LazyVim already sets sensible defaults.
vim.opt.number = true
vim.opt.relativenumber = false

-- Windows: compile treesitter parsers with the WinLibs gcc.
if vim.fn.has("win32") == 1 and not vim.env.CC and vim.fn.executable("gcc") == 1 then
  vim.env.CC = "gcc"
end
