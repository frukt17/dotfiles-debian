-- Установка lazy.nvim (менеджер плагинов)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Плагины
require("lazy").setup({
  { "williamboman/mason.nvim", config = true }, -- Тот самый Mason
  { "williamboman/mason-lspconfig.nvim" },
  { "neovim/nvim-lspconfig" },
})
