return {
	"nvim-treesitter/nvim-treesitter-context",
	event = "BufReadPost",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	opts = {
		max_lines = 3,
		multiline_threshold = 1,
		mode = "cursor",
	},
	keys = {
		{
			"<leader>oc",
			"<cmd>TSContext toggle<CR>",
			desc = "Toggle sticky context",
		},
		{
			"<leader>ox",
			function()
				require("treesitter-context").go_to_context(vim.v.count1)
			end,
			desc = "Jump to enclosing context",
		},
	},
}
