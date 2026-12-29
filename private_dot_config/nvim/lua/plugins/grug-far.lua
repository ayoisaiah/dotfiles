return {
	"MagicDuck/grug-far.nvim",
	cmd = "GrugFar",
	opts = {},
	keys = {
		{
			"<leader>oS",
			function()
				require("grug-far").open()
			end,
			desc = "Search & replace (ripgrep)",
		},
		{
			"<leader>oA",
			function()
				require("grug-far").open({ engine = "astgrep" })
			end,
			desc = "Structural search (ast-grep)",
		},
	},
}
