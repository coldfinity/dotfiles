local wezterm = require("wezterm")
local config = wezterm.config_builder()

--------- COLOR SCHEME ----------
-- config.color_scheme = "Vesper"
config.color_scheme = "Mono Theme (terminal.sexy)"

--------- FONT --------------
-- config.font = wezterm.font("Geist Mono")
--config.font = wezterm.font("Maple Mono")
-- config.font = wezterm.font("JetBrainsMono Nerd Font")
-- config.font = wezterm.font("Iosevka Nerd Font")
--config.font = wezterm.font("Fira Code")
config.font = wezterm.font("VictorMono Nerd Font")

config.font_size = 18
config.line_height = 1.1
config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" }

----------- CURSOR -------------
config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 600
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

---------- TAB BAR -------------
config.enable_tab_bar = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false

--------- WINDOW ---------------
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.8
config.macos_window_background_blur = 60

config.scrollback_lines = 10000

config.initial_cols = 120
config.initial_rows = 34

config.window_padding = {
	left = 10,
	right = 10,
	top = 10,
	bottom = 10,
}

return config
