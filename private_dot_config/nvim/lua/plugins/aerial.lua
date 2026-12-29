return {
	"stevearc/aerial.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"DaikyXendo/nvim-web-devicons",
	},
	opts = {
		backends = { "lsp", "treesitter", "markdown", "asciidoc", "man" },
		on_attach = function(bufnr)
			vim.keymap.set("n", "[a", "<cmd>AerialPrev<CR>", { buffer = bufnr, desc = "Previous symbol (Aerial)" })
			vim.keymap.set("n", "]a", "<cmd>AerialNext<CR>", { buffer = bufnr, desc = "Next symbol (Aerial)" })
		end,
	},
	keys = {
		{ "<leader>oo", "<cmd>AerialToggle!<CR>", desc = "Toggle code outline" },
		{ "<leader>on", "<cmd>AerialNavToggle<CR>", desc = "Toggle outline nav" },
	},
}
