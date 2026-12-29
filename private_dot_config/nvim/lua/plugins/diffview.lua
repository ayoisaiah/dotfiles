return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
	opts = {},
	keys = {
		{
			"<leader>gv",
			function()
				if next(require("diffview.lib").views) == nil then
					vim.cmd("DiffviewOpen")
				else
					vim.cmd("DiffviewClose")
				end
			end,
			desc = "Toggle Diffview",
		},
		{
			"<leader>gH",
			"<cmd>DiffviewFileHistory %<CR>",
			desc = "File history (Diffview)",
		},
	},
}
