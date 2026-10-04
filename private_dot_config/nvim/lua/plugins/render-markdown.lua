return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "mdx" },
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"DaikyXendo/nvim-web-devicons",
	},
	opts = {
		file_types = { "markdown", "mdx" },
		render_modes = { "n", "c", "t" },
		completions = {
			lsp = {
				enabled = true,
			},
		},
	},
}
