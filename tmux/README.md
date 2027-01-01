# tmux Installation & Configuration

1. Clone the TPM repository to your tmux plugins directory

```sh
$ git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

2. Add TPM to your `~/.timux.conf`:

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

This loads popular tmux plugins.

## Prefix Key

The default prefix key for tmux is `Ctrl + b`. Various commands are available using this as the base.

```sh
# Start tmux session

# Install plugins
Ctrl + b => I
```
