local wezterm = require("wezterm")

local act = wezterm.action

-- Keymaps & Mouse Bindings ----------------------------------------------------
return function(config)
	local keys = {
		-- Config / Debug ------------------------------------------------------------
		{
			key = "r",
			mods = "CTRL|SHIFT",
			action = act.ReloadConfiguration,
		},

		-- Clipboard -----------------------------------------------------------------
		{
			key = "c",
			mods = "CTRL|SHIFT",
			action = act.CopyTo("Clipboard"),
		},
		{
			key = "v",
			mods = "CTRL|SHIFT",
			action = act.PasteFrom("Clipboard"),
		},
		{
			key = "Insert",
			mods = "SHIFT",
			action = act.PasteFrom("Clipboard"),
		},

		-- Quick actions -------------------------------------------------------------
		{
			key = "u",
			mods = "ALT",
			action = act.QuickSelectArgs({
				label = "open url",
				patterns = {
					"\\((https?://\\S+)\\)",
					"\\[(https?://\\S+)\\]",
					"\\{(https?://\\S+)\\}",
					"<(https?://\\S+)>",
					"\\bhttps?://\\S+[)/a-zA-Z0-9-]+",
				},
				action = wezterm.action_callback(function(window, pane)
					local url = window:get_selection_text_for_pane(pane)
					wezterm.log_info("opening: " .. url)
					wezterm.open_with(url)
				end),
			}),
		},
	}

	-- NOTE: The following multiplexer keymaps are disabled to avoid clashing with Zellij:
	-- - Leader key: Ctrl-a (clashed with Zellij Tmux-mode prefix)
	-- - Splits: Alt-d (Down), Alt-r (Right)
	-- - Pane navigation: Alt-h, Alt-j, Alt-k, Alt-l
	-- - Tab navigation: Alt-1 through Alt-9, Alt-, / Alt-.
	-- - Tab reordering: Alt-i (MoveLeft), Alt-o (MoveRight), Alt-I, Alt-O
	-- - Pane/Tab/Session management: Leader + (x, z, c, C, w, &, ,, p, s, $, n, [)

	config.keys = keys

	-- Mouse Bindings ------------------------------------------------------------
	config.mouse_bindings = {
		-- Right-click to paste from clipboard
		{
			event = { Down = { streak = 1, button = "Right" } },
			mods = "NONE",
			action = act.PasteFrom("Clipboard"),
		},
		-- Ctrl-Click to open hyperlinks
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "CTRL",
			action = act.OpenLinkAtMouseCursor,
		},
		{
			event = { Down = { streak = 1, button = "Left" } },
			mods = "CTRL",
			action = act.Nop,
		},
		-- Shift-Click to open hyperlinks (bypasses terminal app mouse capture)
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "SHIFT",
			action = act.OpenLinkAtMouseCursor,
		},
		{
			event = { Down = { streak = 1, button = "Left" } },
			mods = "SHIFT",
			action = act.Nop,
		},
		-- Ctrl+Shift-Click to open hyperlinks
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "CTRL|SHIFT",
			action = act.OpenLinkAtMouseCursor,
		},
		{
			event = { Down = { streak = 1, button = "Left" } },
			mods = "CTRL|SHIFT",
			action = act.Nop,
		},
	}
end
