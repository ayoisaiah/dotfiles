return {
	"DNLHC/glance.nvim",
	cmd = "Glance",
	opts = {},
	keys = {
		{ "<leader>lp", "<cmd>Glance definitions<CR>", desc = "Peek definitions" },
		{ "<leader>lR", "<cmd>Glance references<CR>", desc = "Peek references" },
		{ "<leader>lY", "<cmd>Glance type_definitions<CR>", desc = "Peek type definitions" },
		{ "<leader>lM", "<cmd>Glance implementations<CR>", desc = "Peek implementations" },
	},
}
