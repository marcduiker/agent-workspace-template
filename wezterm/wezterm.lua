-- WezTerm config shared between macOS and Windows 11.
-- Loaded from ~/.wezterm.lua (see wezterm/README.md). Don't copy this file;
-- point the stub at it so a `git pull` updates both machines.

local wezterm = require 'wezterm'
local act = wezterm.action
local mux = wezterm.mux
local config = wezterm.config_builder()

local is_windows = wezterm.target_triple:find('windows') ~= nil

-- The repo root, set by the ~/.wezterm.lua stub. Falls back to the home folder.
local repo_dir = DAILY_WORK_DIR or wezterm.home_dir

-- The stub loads this file with dofile(), which WezTerm doesn't watch.
-- Watch it explicitly so edits here reload automatically.
wezterm.add_to_config_reload_watch_list(repo_dir .. '/wezterm/wezterm.lua')

-- Is this executable on PATH? (Windows only; macOS has no `where`.)
local function exe_exists(name)
  if not is_windows then return false end
  local ok, _stdout, _stderr = wezterm.run_child_process { 'where', name }
  return ok
end

local has_pwsh       = exe_exists('pwsh.exe')
local has_powershell = exe_exists('powershell.exe')
local has_cmd        = exe_exists('cmd.exe')

-- WSL distros, each starting in the Linux home folder.
local wsl_domains = is_windows and wezterm.default_wsl_domains() or {}
local first_wsl_name = nil
for _, dom in ipairs(wsl_domains) do
  dom.default_cwd = '~'
end
if #wsl_domains > 0 then
  first_wsl_name = wsl_domains[1].name -- e.g. "WSL:Ubuntu-22.04"
  config.wsl_domains = wsl_domains
end

-- Start new windows and tabs in the native Windows domain rather than WSL.
-- WSL is still there via the launch menu and the Ctrl+Alt+W binding below.
if is_windows then
  config.default_domain = 'local'
  -- PowerShell 7 when installed, otherwise Windows PowerShell, which ships
  -- with Windows 11. Never leave this unset, or WezTerm picks its own default.
  if has_pwsh then
    config.default_prog = { 'pwsh.exe', '-NoLogo' }
  else
    config.default_prog = { 'powershell.exe', '-NoLogo' }
  end
end

-- The native Windows domain on Windows; nil (= the default domain) on macOS.
local native_domain = is_windows and { DomainName = 'local' } or nil

-- Launch menu entries
local launch_menu = {}
if has_pwsh then
  table.insert(launch_menu, {
    label = 'PowerShell (pwsh)',
    domain = { DomainName = 'local' }, -- force the Windows domain
    args = { 'pwsh.exe', '-NoLogo' },
  })
end
if has_powershell then
  table.insert(launch_menu, {
    label = 'PowerShell (Windows)',
    domain = { DomainName = 'local' },
    args = { 'powershell.exe', '-NoLogo' },
  })
end
if has_cmd then
  table.insert(launch_menu, {
    label = 'Command Prompt',
    domain = { DomainName = 'local' },
    args = { 'cmd.exe' },
  })
end
for _, dom in ipairs(wsl_domains) do
  table.insert(launch_menu, {
    label = 'WSL: ' .. dom.distribution,
    domain = { DomainName = dom.name },
  })
end
config.launch_menu = launch_menu

-- Appearance.
-- No color_scheme set = WezTerm's built-in default, same on both machines.
-- To change it, pick a name from https://wezterm.org/colorschemes/ :
-- config.color_scheme = 'Builtin Dark'

-- Dark purple background (overrides the scheme's background).
config.colors = {
  background = '#1e1430',
}

-- Only name fonts that ship with the OS: WezTerm shows a configuration error
-- for any font in the list that isn't installed, even if a later one is.
if is_windows then
  config.font = wezterm.font 'Cascadia Mono'
else
  config.font = wezterm.font 'Menlo'
end
config.font_size = 12
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false

-- Background per pane in the 2x2 grid, so each terminal is easy to tell apart.
-- Pane background colours. Change these to recolour both machines.
local pane_colors = {
  top_left     = '#2a1e2e', -- purple
  top_right    = '#1e2a3a', -- blue
  bottom_left  = '#1e2e24', -- green
  bottom_right = '#2e2a1e', -- amber
}

-- Sets one pane's background with OSC 11, as `pcolor` does.
local function tint(pane, color)
  pane:inject_output('\x1b]11;' .. color .. '\x07')
end

-- Splits a single pane into a 2x2 grid of panes, all in this repo,
-- each with its own background.
local function make_grid(top_left)
  local top_right = top_left:split { direction = 'Right', size = 0.5, cwd = repo_dir }
  local bottom_left = top_left:split { direction = 'Bottom', size = 0.5, cwd = repo_dir }
  local bottom_right = top_right:split { direction = 'Bottom', size = 0.5, cwd = repo_dir }
  tint(top_left, pane_colors.top_left)
  tint(top_right, pane_colors.top_right)
  tint(bottom_left, pane_colors.bottom_left)
  tint(bottom_right, pane_colors.bottom_right)
  top_left:activate()
end

-- On launch: one maximized window with the 2x2 grid.
wezterm.on('gui-startup', function(cmd)
  local args = cmd or {}
  args.cwd = args.cwd or repo_dir
  args.domain = args.domain or native_domain
  local _, top_left, window = mux.spawn_window(args)
  window:gui_window():maximize()
  make_grid(top_left)
end)

-- Yazi file manager.
-- yazi is installed as a native Windows binary, so pin it to the `local`
-- domain so it also works from a WSL pane. On macOS there is only one
-- domain, so inherit whatever the current pane uses.
local function spawn_yazi(window, pane, action_builder)
  local command = { args = { 'yazi' } }

  if is_windows then
    command.domain = { DomainName = 'local' }
  end

  -- Carry the cwd across only when the source pane is already native; a WSL
  -- path like /home/<user> is meaningless to a Windows process.
  if (not is_windows) or pane:get_domain_name() == 'local' then
    local cwd = pane:get_current_working_dir()
    if cwd then
      command.cwd = cwd.file_path or tostring(cwd)
    end
  end

  window:perform_action(action_builder(command), pane)
end

-- Keybindings
local keys = {}

-- Cmd+Shift+G (macOS) / Ctrl+Shift+G (Windows): new tab with the 2x2 grid.
table.insert(keys, {
  key = 'g',
  mods = is_windows and 'CTRL|SHIFT' or 'SUPER|SHIFT',
  action = wezterm.action_callback(function(window, _)
    local _, top_left, _ = window:mux_window():spawn_tab { cwd = repo_dir, domain = native_domain }
    make_grid(top_left)
  end),
})

-- WSL new tab (Windows only)
if first_wsl_name then
  table.insert(keys, {
    key = 'w', mods = 'CTRL|ALT',
    action = act.SpawnTab { DomainName = first_wsl_name },
  })
elseif is_windows then
  table.insert(keys, {
    key = 'w', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab { args = { 'wsl.exe' } },
  })
end

-- PowerShell new tab in the Windows domain (no vanish)
if has_pwsh then
  table.insert(keys, {
    key = 'p', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab {
      domain = { DomainName = 'local' },
      args = { 'pwsh.exe', '-NoLogo' },
    },
  })
elseif has_powershell then
  table.insert(keys, {
    key = 'p', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab {
      domain = { DomainName = 'local' },
      args = { 'powershell.exe', '-NoLogo' },
    },
  })
end

-- cmd new tab in the Windows domain (no vanish)
if has_cmd then
  table.insert(keys, {
    key = 'c', mods = 'CTRL|ALT',
    action = act.SpawnCommandInNewTab {
      domain = { DomainName = 'local' },
      args = { 'cmd.exe' },
    },
  })
end

-- Split panes (inherit the current domain)
table.insert(keys, {
  key = '\\', mods = 'CTRL|ALT',
  action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
})
table.insert(keys, {
  key = '-', mods = 'CTRL|ALT',
  action = act.SplitVertical { domain = 'CurrentPaneDomain' },
})

-- Split the current pane and open yazi on the right
table.insert(keys, {
  key = 'y', mods = 'CTRL|ALT',
  action = wezterm.action_callback(function(window, pane)
    spawn_yazi(window, pane, function(command)
      return act.SplitPane {
        direction = 'Right',
        size = { Percent = 40 },
        command = command,
      }
    end)
  end),
})

-- Open yazi full-size in its own tab
table.insert(keys, {
  key = 'Y', mods = 'CTRL|ALT|SHIFT',
  action = wezterm.action_callback(function(window, pane)
    spawn_yazi(window, pane, function(command)
      return act.SpawnCommandInNewTab(command)
    end)
  end),
})

-- Tab switching
for i = 1, 9 do
  table.insert(keys, {
    key = tostring(i), mods = 'ALT', action = act.ActivateTab(i - 1),
  })
end
table.insert(keys, { key = 'Tab', mods = 'CTRL', action = act.ActivateTabRelative(1) })
table.insert(keys, { key = 'Tab', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) })
table.insert(keys, { key = 'w', mods = 'CTRL|SHIFT', action = act.CloseCurrentTab { confirm = true } })
table.insert(keys, { key = 'r', mods = 'CTRL|SHIFT', action = act.ReloadConfiguration })

config.keys = keys

return config
