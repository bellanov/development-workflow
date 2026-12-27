# multilang.nvim

Starter Neovim plugin for Python, TypeScript, and Terraform. Requires Neovim 0.11+.

## Language servers

Install these on your `PATH`:

- Python: `pip install pyright` (provides `pyright-langserver`)
- TypeScript: `npm i -g typescript typescript-language-server`
- Terraform: install `terraform-ls` from HashiCorp

## Install with lazy.nvim

```lua
{
  dir = "/root/multilang.nvim",  -- or your git repo, e.g. "you/multilang.nvim"
  config = function()
    require("multilang").setup({ lsp = true })
  end,
}
```

## Layout

- `lua/multilang/init.lua`: server definitions and `setup()`
- `ftplugin/<filetype>.lua`: per-language buffer options
