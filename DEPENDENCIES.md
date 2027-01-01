# Dependencies

## WezTerm

- [WezTerm](https://wezfurlong.org/wezterm/) installed and available as the
  terminal emulator.

## tmux

- `tmux` installed.
- `git` installed to clone and manage the
  [TPM](https://github.com/tmux-plugins/tpm) plugin manager.
- TPM installed at `~/.tmux/plugins/tpm`; TPM installs the plugins configured in
  `tmux/.tmux.conf`.

## Neovim

- Neovim 0.11 or newer.
- `git`, used to bootstrap `lazy.nvim`.
- Node.js and `npm`, used to install the TypeScript and Python language servers:

  ```sh
  npm install -g pyright
  npm install -g typescript typescript-language-server
  ```

- `terraform-ls` installed and available on `PATH`.
- The repository cloned so `neovim/multilang.nvim` is available at
  `~/neovim/multilang.nvim`, as expected by `neovim/init.lua`.

## GitHub CLI

- [GitHub CLI](https://cli.github.com/) (`gh`) installed and authenticated with
  access to the repository and project APIs.

## Copilot

- GitHub Copilot CLI installed.
- An authenticated GitHub account with access to the GitHub MCP `projects`
  toolset.
- The project skill files under `copilot/skills/` available to Copilot.

## Markdown rendering

Install [`mdcat`](https://github.com/swsnr/mdcat) to view Markdown files in
the terminal:

```sh
sudo apt update
sudo apt install cargo pkg-config libssl-dev
cargo install mdcat
```

Then render a Markdown file with:

```sh
mdcat README.md
```
