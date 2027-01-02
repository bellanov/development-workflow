-- Lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/site/pack/lazy/start/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Line number configuration
vim.opt.number = true
vim.opt.relativenumber = true

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  severity_sort = true,
})

-- Code completion / suggestion hotkeys
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    vim.keymap.set('n', ']d', function()
      vim.diagnostic.jump({ count = 1 })
    end, { buffer = args.buf })
    vim.keymap.set('n', '[d', function()
      vim.diagnostic.jump({ count = -1 })
    end, { buffer = args.buf })
    vim.keymap.set('n', 'gl', function()
      vim.diagnostic.open_float(nil, { focus = true, scope = 'line' })
    end, { buffer = args.buf })
    vim.keymap.set('n', '<leader>xd', vim.diagnostic.setloclist, { buffer = args.buf })

    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf, {
        autotrigger = true,
      })
    end
  end,
})

-- Load plugins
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
