local M = {}

M.ensure_installed = {
	"bash",
	"comment",
	"css",
	"csv",
	"diff",
	"dockerfile",
	"fish",
	"git_config",
	"git_rebase",
	"gitattributes",
	"gitcommit",
	"gitignore",
	"go",
	"gomod",
	"gosum",
	"gpg",
	"html",
	"http",
	"java",
	"javascript",
	"json",
	"json5",
	"jq",
	"kdl",
	"lua",
	"markdown",
	"markdown_inline",
	"nginx",
	"python",
	"pug",
	"powershell",
	"promql",
	"regex",
	"ruby",
	"rust",
	"sql",
	"scss",
	"ssh_config",
	"tmux",
	"toml",
	"typescript",
	"vrl",
	"vim",
	"vimdoc",
	"xml",
	"yaml",
}

M.opts = {
	install_dir = vim.fn.stdpath("data") .. "/site",
}

function M.refresh_visible()
	local refreshed = {}
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		if not refreshed[buf] then
			if vim.bo[buf].filetype == "" then
				local filetype = vim.filetype.match({ buf = buf })
				if filetype then
					vim.bo[buf].filetype = filetype
				end
			end

			if vim.bo[buf].filetype ~= "" then
				vim.treesitter.stop(buf)
				if pcall(vim.treesitter.start, buf) then
					vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end

			refreshed[buf] = true
		end
	end
end

function M.setup()
	vim.treesitter.language.register("markdown", "mdx")

	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("treesitter", { clear = true }),
		callback = function()
			if pcall(vim.treesitter.start) then
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end,
		desc = "Enable Tree-sitter highlighting and indentation",
	})
end

return M
