-- Lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/site/pack/lazy/start/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

vim.opt.number = true
vim.opt.relativenumber = true

require('lazy').setup({
  {
    'folke/tokyonight.nvim',
    name = 'tokyonight',
    config = function()
      require('tokyonight').setup({ style = 'night' })
      vim.cmd('colorscheme tokyonight')
    end,
  },
  {
    dir = vim.fn.expand("~/neovim/multilang.nvim"),  -- path to this repo's clone
    config = function()
      require("multilang").setup({ lsp = true })
    end,
  },
})
