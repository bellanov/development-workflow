# neovim
neovim configuration.

## Dependencies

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

## Subdirectories

- `neovim/` — Neovim configuration, including the Lua plugin setup,
  filetype-specific settings, and usage tutorial.
- `tmux/` — tmux configuration and documentation for sessions, windows,
  panes, and plugins.
- `wezterm/` — WezTerm configuration and color-scheme notes.
