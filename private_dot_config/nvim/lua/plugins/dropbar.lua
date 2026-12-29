return {
	"Bekaboo/dropbar.nvim",
	event = "BufReadPost",
	opts = {},
	keys = {
		{
			"<leader>ob",
			function()
				require("dropbar.api").pick()
			end,
			desc = "Pick breadcrumb",
		},
	},
}
