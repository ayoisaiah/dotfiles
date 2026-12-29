return {
	"cbochs/grapple.nvim",
	dependencies = {
		"DaikyXendo/nvim-web-devicons",
	},
	opts = {
		scope = "git",
	},
	keys = {
		{ "<leader>oa", "<cmd>Grapple toggle<CR>", desc = "Pin/unpin file" },
		{ "<leader>og", "<cmd>Grapple toggle_tags<CR>", desc = "Toggle pinned files" },
		{ "<leader>o1", "<cmd>Grapple select index=1<CR>", desc = "Pinned file 1" },
		{ "<leader>o2", "<cmd>Grapple select index=2<CR>", desc = "Pinned file 2" },
		{ "<leader>o3", "<cmd>Grapple select index=3<CR>", desc = "Pinned file 3" },
		{ "<leader>o4", "<cmd>Grapple select index=4<CR>", desc = "Pinned file 4" },
		{ "<leader>o5", "<cmd>Grapple select index=5<CR>", desc = "Pinned file 5" },
	},
}
