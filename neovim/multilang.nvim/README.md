# neovim Configuration & Usage

Starter Neovim plugin for Python, TypeScript, and Terraform. Requires Neovim 0.11+.

## Language servers

Install these on your `PATH`:

- Python: `npm install -g pyright` (provides `pyright-langserver`)
- TypeScript: `npm i -g typescript typescript-language-server`
- Terraform: install `terraform-ls` from HashiCorp

## Install with lazy.nvim

```lua
{
  dir = vim.fn.expand("~/neovim/multilang.nvim"),  -- path to this repo's clone
  config = function()
    require("multilang").setup({ lsp = true })
  end,
}
```

## Layout

- `lua/multilang/init.lua`: server definitions and `setup()`
- `ftplugin/<filetype>.lua`: per-language buffer options

## Tutorial

A tutorial detailing neovim usage is available within the `TUTORIAL.md` file.
