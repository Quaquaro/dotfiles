local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.default_prog = { '/opt/homebrew/bin/fish' }

-- config.color_scheme = "Batman"

config.colors = {
	foreground = "#CBE0F0",
	background = "#011423",
	cursor_bg = "#47FF9C",
	cursor_border = "#47FF9C",
	cursor_fg = "#011423",
	selection_bg = "#033259",
	selection_fg = "#CBE0F0",
	ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#a277ff", "#24EAF7", "#24EAF7" },
	brights = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
}

config.font = wezterm.font("MesloLGS Nerd Font Mono")
config.font_size = 19

config.enable_tab_bar = false

config.window_decorations = "RESIZE"

config.window_background_opacity = 0.8
config.macos_window_background_blur = 10

config.disable_default_key_bindings = true

local MOD ='CMD'

config.keys = {

{ key = 'Tab', mods = 'OPT', action = wezterm.action.ActivateTabRelative(1) },

{ key = 'Enter', mods = MOD, action = wezterm.action.TogglePaneZoomState },

{ key = 'p', mods = MOD, action = wezterm.action.ActivateCommandPalette },

{ key = 'e', mods = MOD, action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' } },

{ key = 'o', mods = MOD, action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } },

{ key = 'w', mods = MOD, action = wezterm.action.CloseCurrentTab { confirm = false } },

{ key = 't', mods = MOD, action = wezterm.action.SpawnTab 'CurrentPaneDomain' },
{ key = 'f', mods = MOD, action = wezterm.action.ToggleFullScreen },

{ key = 'g', mods = MOD, action = wezterm.action.Search { CaseSensitiveString = '' } },

{ key = 'd', mods = MOD, action = wezterm.action.CloseCurrentPane { confirm = false } },

{ key = 'LeftArrow', mods = MOD, action = wezterm.action.ActivatePaneDirection 'Left' },

{ key = 'RightArrow', mods = MOD, action = wezterm.action.ActivatePaneDirection 'Right' },

{ key = 'UpArrow', mods = MOD, action = wezterm.action.ActivatePaneDirection 'Up' },

{ key = 'DownArrow', mods = MOD, action = wezterm.action.ActivatePaneDirection 'Down' },
}

return config
