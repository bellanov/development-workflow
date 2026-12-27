local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local act = wezterm.action
local startup_dir = '/home/bella'

config.default_domain = 'WSL:Ubuntu'

config.keys = {
  -- Disable bracketed paste mode
  { key = 'v', mods = 'CTRL', action = wezterm.action.PasteFrom 'Clipboard' },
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
