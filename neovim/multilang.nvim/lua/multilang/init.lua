local M = {}

M.servers = {
  pyright = {
    cmd = { "pyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", "setup.py", ".git" },
  },
  ts_ls = {
    cmd = { "typescript-language-server", "--stdio" },
    filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    root_markers = { "tsconfig.json", "package.json", ".git" },
  },
  terraformls = {
    cmd = { "terraform-ls", "serve" },
    filetypes = { "terraform", "terraform-vars" },
    root_markers = { ".terraform", ".git" },
  },
}

M.defaults = { lsp = true }

function M.setup(opts)
  opts = vim.tbl_deep_extend("force", M.defaults, opts or {})
  if not opts.lsp then
    return
  end
  for name, cfg in pairs(M.servers) do
    vim.lsp.config(name, cfg)
    vim.lsp.enable(name)
  end
end

return M
