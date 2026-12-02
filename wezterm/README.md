# WezTerm setup

[`wezterm.lua`](wezterm.lua) is the shared WezTerm config for the Mac and the
Windows 11 machine. When WezTerm starts, it opens one maximized window split
into four panes (2×2), all in this repo. Each pane gets its own background
(purple, blue, green, amber), set in `pane_colors` in `wezterm.lua`. Other
panes and tabs use `config.colors.background` (dark purple). Change either in
`wezterm.lua` to change them on both machines.

WezTerm reads `~/.wezterm.lua`. On each machine, that file is a one-line stub
that loads the config from this repo, so `git pull` is all it takes to sync.

## macOS

From the repo root:

```bash
cat > ~/.wezterm.lua <<EOF
DAILY_WORK_DIR = '$(pwd)'
return dofile(DAILY_WORK_DIR .. '/wezterm/wezterm.lua')
EOF
```

## Windows 11

1. Install WezTerm: `winget install wez.wezterm`
2. Clone this repo, for example to `C:\Users\<you>\dev\pers\daily-work`.
3. In PowerShell, from the repo root:

   ```powershell
   $repo = (Get-Location).Path -replace '\\', '/'
   Set-Content -Path "$HOME\.wezterm.lua" -Value "DAILY_WORK_DIR = '$repo'`nreturn dofile(DAILY_WORK_DIR .. '/wezterm/wezterm.lua')"
   ```

The panes run PowerShell 7 (`pwsh`) if it is installed, otherwise Windows
PowerShell. Install PowerShell 7 with `winget install Microsoft.PowerShell`.

## Keybindings

| Keys | Does |
|---|---|
| Cmd+Shift+G (macOS) / Ctrl+Shift+G (Windows) | New tab with the 2×2 grid |
| Ctrl+Alt+W | New tab in the first WSL distro (Windows only) |
| Ctrl+Alt+P | New tab in PowerShell (native Windows domain) |
| Ctrl+Alt+C | New tab in Command Prompt |
| Ctrl+Alt+\ | Split the pane horizontally |
| Ctrl+Alt+- | Split the pane vertically |
| Ctrl+Alt+Y | Split the pane and open yazi on the right (40%) |
| Ctrl+Alt+Shift+Y | Open yazi in its own tab |
| Alt+1 … Alt+9 | Go to tab 1–9 |
| Ctrl+Tab / Ctrl+Shift+Tab | Next / previous tab |
| Ctrl+Shift+W | Close the tab (with confirmation) |
| Ctrl+Shift+R | Reload the config |

The Windows-only bindings are added only when the matching executable is on
`PATH`, so the same file works unchanged on macOS.

## Notes

- The 2×2 layout is created when WezTerm starts. Restart WezTerm after
  setting it up.
- Config changes (colors, fonts) reload automatically while WezTerm runs.
- The font is Cascadia Mono on Windows and Menlo on macOS. Both ship with
  the OS, so neither machine needs an extra font installed.
- New windows and tabs open in the native Windows domain, not WSL. WSL is in
  the launch menu (together with PowerShell and Command Prompt) and on
  Ctrl+Alt+W, and each WSL tab starts in the Linux home folder.
