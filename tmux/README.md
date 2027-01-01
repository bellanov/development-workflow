# tmux Installation & Configuration

1. Clone the TPM repository to your tmux plugins directory

```sh
$ git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

2. Add TPM to your `~/.tmux.conf`:

```sh
# List of plugins
set -g @plugin 'tmux-plugins/tpm'

# Initialize TMUX plugin manager (keep this line at the very bottom of tmux.conf)
run '~/.tmux/plugins/tpm/tpm'
```

3. Reload your tmux configuration:

```sh
tmux source-file ~/.tmux.conf
```

## Adding Plugins

To add a plugin, include it in your `.tmux.conf` file:

```sh
# List of plugins
set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'tmux-plugins/tmux-sensible'
set -g @plugin 'tmux-plugins/tmux-resurrect'
set -g @plugin 'tmux-plugins/tmux-continuum'
```

After adding the plugins, reload `~/.tmux.conf`, then press `Ctrl+b`, followed by capital `I`, to download and load them with TPM.

## Sessions

`tmux` organizes workspaces into sessions → windows → panes. Most keyboard shortcuts use the default prefix key (Ctrl + b, released), then a command key:

- `tmux new -s work` — Start a named session
- `tmux ls` — List active sessions
- `tmux attach -t work` (or `tmux a`) — Reattach to a session
- `Ctrl+b`, then `d` — Detach and leave processes running
- `tmux kill-session -t work` — Close a session

## Windows

- `Ctrl+b`, then `c` — Create a window
- `Ctrl+b`, then `n` / `p` — Next / previous window
- `Ctrl+b`, then `0`–`9` — Jump to a window by number
- `Ctrl+b`, then `,` — Rename the current window
- `Ctrl+b`, then `w` — Pick a window/session from a tree

## Panes

- `Ctrl+b`, then `%` — Split left/right
- `Ctrl+b`, then `"` — Split top/bottom
- `Ctrl+b`, then `←` / `↓` / `↑` / `→` (or `o`) — Move between panes
- `Ctrl+b`, then `z` — Toggle full-screen zoom on a pane
- `Ctrl+b`, then `x` — Close a pane
- `Ctrl+b`, then `[` — Enter copy/scroll mode (`q` to exit)
