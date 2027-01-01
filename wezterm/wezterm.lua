local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local act = wezterm.action

-- Replace with your own home directory
local startup_dir = '/home/bella'

-- Replace with your WSL distribution
config.default_domain = 'WSL:Ubuntu'

config.color_scheme = 'tokyonight' -- tokyonight | tokyonight_storm | tokyonight_day

config.keys = {
  {
    key = 't',
    mods = 'CTRL|SHIFT',
    action = act.SpawnCommandInNewTab { cwd = startup_dir },
  },
  -- New window always opens in startup_dir
  {
    key = 'n',
    mods = 'CTRL|SHIFT',
    action = act.SpawnCommandInNewWindow { cwd = startup_dir },
  },
  -- Vertical split (side-by-side panes) always opens in startup_dir
  {
    key = '%',
    mods = 'CTRL|SHIFT|ALT',
    action = act.SplitHorizontal { cwd = startup_dir },
  },
  -- Horizontal split (top-and-bottom panes) always opens in startup_dir
  {
    key = '"',
    mods = 'CTRL|SHIFT|ALT',
    action = act.SplitVertical { cwd = startup_dir },
  },
}

return config
