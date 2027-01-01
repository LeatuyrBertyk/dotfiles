local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.colors = {
	foreground = "#839395",
	background = "#001419",
	cursor_bg = "#839395",
	cursor_border = "#839395",
	cursor_fg = "#001419",
	selection_bg = "#002c38",
	selection_fg = "#839395",
	ansi = { "#001419", "#db302d", "#849900", "#b28500", "#268bd3", "#d23681", "#29a298", "#9eabac" },
	brights = { "#576d74", "#db302d", "#849900", "#b28500", "#268bd3", "#d23681", "#29a298", "#839395" },
}

config.font = wezterm.font("PlemolJP Console NF Regular")
config.font_size = 11

config.enable_tab_bar = false

config.window_decorations = "RESIZE"
config.window_background_opacity = 0.8
config.macos_window_background_blur = 10

return config
