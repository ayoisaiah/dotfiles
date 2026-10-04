local wezterm = require("wezterm")
local appearance = require("appearance")

return function(config)
	config.check_for_updates = false

	-- Tab bar disabled; Zellij manages tabs and status bar
	config.enable_tab_bar = false

	-- Leader key disabled; clashes with Zellij's Tmux-mode prefix (Ctrl-a)
	-- config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 2000 }

	config.font = wezterm.font("JetBrainsMono Nerd Font")
	config.font_size = 10.0

	config.color_scheme = appearance.color_scheme
	config.window_decorations = "RESIZE"
	if wezterm.target_triple:find("windows") then
		config.default_domain = "WSL:Ubuntu-24.04"
	end
	config.default_cursor_style = "SteadyBar"
end
