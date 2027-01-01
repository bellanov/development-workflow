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
- Copy `neovim/init.lua` and `neovim/lazy-lock.json` to `~/.config/nvim/`.
- Copy `neovim/multilang.nvim` to `~/neovim/multilang.nvim`, as described in
  the [Neovim installation instructions](neovim/README.md).

## GitHub CLI

- [GitHub CLI](https://cli.github.com/) (`gh`) installed and authenticated with
  access to the repository and project APIs.

## Copilot

- GitHub Copilot CLI installed.
- An authenticated GitHub account with access to the GitHub MCP `projects`
  toolset.
- Copy the skill directory from `copilot/skills/` into `~/.copilot/skills/`.
- Merge the desired settings from `copilot/settings.json` into
  `~/.copilot/settings.json` so the CLI loads them.

## Terminal file browsing

Install `fd-find`, `fzf`, `bat`, and Neovim:

```sh
sudo apt install fd-find fzf bat neovim
```

On Debian and Ubuntu, these tools may be available as `fdfind` and `batcat`.
Add this function to `~/.bashrc` or `~/.zshrc`:

```sh
fb() {
  local file
  file=$(fdfind --type f | fzf --preview 'batcat --color=always --line-range=:200 {}')
  [ -n "$file" ] && nvim "$file"
}
```

Reload the shell with `source ~/.bashrc`, then run `fb` to search for a file,
preview it, and open the selection in Neovim.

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
