return {
	"stevearc/quicker.nvim",
	ft = "qf",
	opts = {},
	keys = {
		{
			"<leader>oq",
			function()
				require("quicker").toggle()
			end,
			desc = "Toggle quickfix (Quicker)",
		},
		{
			"<leader>ol",
			function()
				require("quicker").toggle({ loclist = true })
			end,
			desc = "Toggle loclist (Quicker)",
		},
	},
}
