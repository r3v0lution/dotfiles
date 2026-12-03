-- LazyVim bootstrap, based on the official starter.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Failed to clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

local spec = {
  { "LazyVim/LazyVim", import = "lazyvim.plugins" },
}

-- Language support that needs Node. Added only where npm exists, so servers
-- without it stay quiet. Use :LazyExtras to add more.
if vim.fn.executable("npm") == 1 then
  for _, lang in ipairs({ "docker", "json", "markdown", "python", "yaml" }) do
    table.insert(spec, { import = "lazyvim.plugins.extras.lang." .. lang })
  end
end

table.insert(spec, { import = "plugins" })

require("lazy").setup({
  spec = spec,
  defaults = { lazy = false, version = false },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = { enabled = true, notify = false },
})
