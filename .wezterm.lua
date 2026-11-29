-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Set the color scheme
-- config.color_scheme = "Vesper"
config.color_scheme = "Mono Theme (terminal.sexy)"

-- This is where you actually apply your config choices

--config.font = wezterm.font("Maple Mono")
-- config.font = wezterm.font("JetBrainsMono Nerd Font")
-- config.font = wezterm.font("Iosevka Nerd Font")
config.font = wezterm.font("Kode Mono")
--config.font = wezterm.font("Fira Code")
-- config.font = wezterm.font("SF Mono")

config.font_size = 18
-- config.line_height = 1.2
config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" }

config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 600
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

config.enable_tab_bar = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false

config.window_decorations = "RESIZE"
config.window_background_opacity = 0.8
config.macos_window_background_blur = 60

config.scrollback_lines = 10000

-- cols = width, rows = height. These were the other way round, which asked
-- for a 50-column, 150-row window: roughly 400x2400px, taller than either
-- monitor. Tiling hid it, but floating the window showed a sliver running
-- off the bottom of the screen.
config.initial_cols = 120
config.initial_rows = 34

config.window_padding = {
	left = 10,
	right = 10,
	top = 10,
	bottom = 10,
}

return config
