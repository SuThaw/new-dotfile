-- ═══════════════════════════════════════════════════════════════════════════
--  WezTerm Configuration
--  Description: Modern terminal emulator configuration
-- ═══════════════════════════════════════════════════════════════════════════

local wezterm = require("wezterm")
local act = wezterm.action

-- This table will hold the configuration
local config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- ╭──────────────────────────────────────────────────────────╮
-- │                    General Settings                      │
-- ╰──────────────────────────────────────────────────────────╯

-- Performance
config.max_fps = 120
config.animation_fps = 60
config.enable_wayland = false

-- Disable update checks
config.check_for_updates = false

-- ╭──────────────────────────────────────────────────────────╮
-- │                      Appearance                          │
-- ╰──────────────────────────────────────────────────────────╯

-- Color scheme
config.color_scheme = "Catppuccin Mocha"

-- Font configuration
config.font = wezterm.font_with_fallback({
  {
    family = "JetBrainsMono Nerd Font",
    weight = "Regular",
  },
  "Fira Code",
  "SF Mono",
})

config.font_size = 14.0
config.line_height = 1.2
config.freetype_load_target = "Light"
config.freetype_render_target = "HorizontalLcd"

-- Cursor
config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"
config.cursor_blink_rate = 700

-- Window appearance
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.95
config.macos_window_background_blur = 20
config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 10,
}

-- Tab bar
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = false
config.use_fancy_tab_bar = false
config.tab_max_width = 32

-- Tab bar colors (Catppuccin Mocha)
config.colors = {
  tab_bar = {
    background = "#1e1e2e",
    active_tab = {
      bg_color = "#89b4fa",
      fg_color = "#1e1e2e",
      intensity = "Bold",
    },
    inactive_tab = {
      bg_color = "#313244",
      fg_color = "#cdd6f4",
    },
    inactive_tab_hover = {
      bg_color = "#45475a",
      fg_color = "#cdd6f4",
      italic = false,
    },
    new_tab = {
      bg_color = "#1e1e2e",
      fg_color = "#cdd6f4",
    },
    new_tab_hover = {
      bg_color = "#45475a",
      fg_color = "#cdd6f4",
    },
  },
}

-- ╭──────────────────────────────────────────────────────────╮
-- │                      Behavior                            │
-- ╰──────────────────────────────────────────────────────────╯

-- Scrollback
config.scrollback_lines = 10000

-- Copy on select
config.automatically_reload_config = true

-- Don't ask for confirmation when closing
config.window_close_confirmation = "NeverPrompt"

-- Initial window size
config.initial_cols = 120
config.initial_rows = 40

-- ╭──────────────────────────────────────────────────────────╮
-- │                     Key Bindings                         │
-- ╰──────────────────────────────────────────────────────────╯

config.keys = {
  -- ═══ Pane Management ═══
  -- Split panes
  {
    key = "|",
    mods = "SHIFT|CMD",
    action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
  },
  {
    key = "_",
    mods = "SHIFT|CMD",
    action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
  },
  
  -- Navigate panes (matches tmux/vim)
  {
    key = "h",
    mods = "CTRL",
    action = act.ActivatePaneDirection("Left"),
  },
  {
    key = "j",
    mods = "CTRL",
    action = act.ActivatePaneDirection("Down"),
  },
  {
    key = "k",
    mods = "CTRL",
    action = act.ActivatePaneDirection("Up"),
  },
  {
    key = "l",
    mods = "CTRL",
    action = act.ActivatePaneDirection("Right"),
  },
  
  -- Resize panes
  {
    key = "LeftArrow",
    mods = "SHIFT",
    action = act.AdjustPaneSize({ "Left", 5 }),
  },
  {
    key = "RightArrow",
    mods = "SHIFT",
    action = act.AdjustPaneSize({ "Right", 5 }),
  },
  {
    key = "UpArrow",
    mods = "SHIFT",
    action = act.AdjustPaneSize({ "Up", 5 }),
  },
  {
    key = "DownArrow",
    mods = "SHIFT",
    action = act.AdjustPaneSize({ "Down", 5 }),
  },
  
  -- Close pane
  {
    key = "w",
    mods = "CMD",
    action = act.CloseCurrentPane({ confirm = false }),
  },
  
  -- ═══ Tab Management ═══
  -- New tab
  {
    key = "t",
    mods = "CMD",
    action = act.SpawnTab("CurrentPaneDomain"),
  },
  
  -- Navigate tabs
  {
    key = "Tab",
    mods = "CTRL",
    action = act.ActivateTabRelative(1),
  },
  {
    key = "Tab",
    mods = "CTRL|SHIFT",
    action = act.ActivateTabRelative(-1),
  },
  
  -- Direct tab selection
  {
    key = "1",
    mods = "CMD",
    action = act.ActivateTab(0),
  },
  {
    key = "2",
    mods = "CMD",
    action = act.ActivateTab(1),
  },
  {
    key = "3",
    mods = "CMD",
    action = act.ActivateTab(2),
  },
  {
    key = "4",
    mods = "CMD",
    action = act.ActivateTab(3),
  },
  {
    key = "5",
    mods = "CMD",
    action = act.ActivateTab(4),
  },
  {
    key = "6",
    mods = "CMD",
    action = act.ActivateTab(5),
  },
  {
    key = "7",
    mods = "CMD",
    action = act.ActivateTab(6),
  },
  {
    key = "8",
    mods = "CMD",
    action = act.ActivateTab(7),
  },
  {
    key = "9",
    mods = "CMD",
    action = act.ActivateTab(-1),
  },
  
  -- ═══ Copy/Paste ═══
  {
    key = "c",
    mods = "CMD",
    action = act.CopyTo("Clipboard"),
  },
  {
    key = "v",
    mods = "CMD",
    action = act.PasteFrom("Clipboard"),
  },
  
  -- ═══ Font Size ═══
  {
    key = "+",
    mods = "CMD",
    action = act.IncreaseFontSize,
  },
  {
    key = "-",
    mods = "CMD",
    action = act.DecreaseFontSize,
  },
  {
    key = "0",
    mods = "CMD",
    action = act.ResetFontSize,
  },
  
  -- ═══ Search ═══
  {
    key = "f",
    mods = "CMD",
    action = act.Search({ CaseInSensitiveString = "" }),
  },
  
  -- ═══ Misc ═══
  -- Toggle fullscreen
  {
    key = "Enter",
    mods = "CMD",
    action = act.ToggleFullScreen,
  },
  
  -- Clear scrollback
  {
    key = "k",
    mods = "CMD",
    action = act.ClearScrollback("ScrollbackAndViewport"),
  },
  
  -- Reload configuration
  {
    key = "r",
    mods = "CMD|SHIFT",
    action = act.ReloadConfiguration,
  },
  
  -- Show debug overlay
  {
    key = "l",
    mods = "CMD|SHIFT",
    action = act.ShowDebugOverlay,
  },
}

-- ╭──────────────────────────────────────────────────────────╮
-- │                    Mouse Bindings                        │
-- ╰──────────────────────────────────────────────────────────╯

config.mouse_bindings = {
  -- Open links on Cmd+Click
  {
    event = { Up = { streak = 1, button = "Left" } },
    mods = "CMD",
    action = act.OpenLinkAtMouseCursor,
  },
  
  -- Right click paste
  {
    event = { Down = { streak = 1, button = "Right" } },
    mods = "NONE",
    action = act.PasteFrom("Clipboard"),
  },
}

-- ╭──────────────────────────────────────────────────────────╮
-- │                  Platform Specific                       │
-- ╰──────────────────────────────────────────────────────────╯

if wezterm.target_triple == "x86_64-pc-windows-msvc" then
  -- Windows specific config
  config.default_prog = { "powershell.exe" }
elseif wezterm.target_triple == "x86_64-apple-darwin" or wezterm.target_triple == "aarch64-apple-darwin" then
  -- macOS specific config
  config.native_macos_fullscreen_mode = true
  config.window_background_opacity = 0.95
  config.macos_window_background_blur = 20
end

-- Return the configuration to wezterm
return config
