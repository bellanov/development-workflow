local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local act = wezterm.action
-- Optional absolute path in the selected domain, set in the host environment.
local startup_dir = os.getenv 'WEZTERM_STARTUP_DIR'
if startup_dir == '' then
  startup_dir = nil
end

-- Optional registered domain, for example WSL:Ubuntu.
local default_domain = os.getenv 'WEZTERM_DEFAULT_DOMAIN'
if default_domain and default_domain ~= '' then
  config.default_domain = default_domain
end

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
