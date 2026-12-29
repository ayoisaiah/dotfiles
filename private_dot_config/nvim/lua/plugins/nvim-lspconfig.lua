local config = function()
	local mason_lspconfig = require("mason-lspconfig")
	local blink = require("blink.cmp")
	local lsp_configs = require("lang.servers")
	local wk = require("which-key")

	local function telescope_builtin(name, opts)
		return function()
			require("telescope.builtin")[name](opts or {})
		end
	end

	-- LSP mappings
	local function toggle_inlay_hints()
		local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
		vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
	end

	local function toggle_virtual_lines()
		local current = vim.diagnostic.config().virtual_lines
		vim.diagnostic.config({
			virtual_lines = not current and { current_line = true } or false,
		})
	end

	wk.add({
		{ "<leader>l", group = "LSP" },
		{ "<leader>la", vim.lsp.buf.code_action, desc = "LSP code action" },
		{ "<leader>lW", telescope_builtin("lsp_dynamic_workspace_symbols"), desc = "Dynamic workspace symbols" },
		{ "<leader>ld", vim.lsp.buf.definition, desc = "Go to definition" },
		{ "<leader>lD", "<cmd>ToggleDiag<CR>", desc = "Toggle diagnostics / warnings" },
		{
			"<leader>lf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			desc = "Format buffer",
		},
		{ "<leader>lh", toggle_inlay_hints, desc = "Toggle inlay hints" },
		{ "<leader>li", telescope_builtin("lsp_incoming_calls"), desc = "Incoming calls" },
		{ "<leader>lI", vim.lsp.buf.implementation, desc = "Go to implementation" },
		{ "<leader>lk", vim.lsp.buf.signature_help, desc = "Signature help" },
		{ "<leader>lL", toggle_virtual_lines, desc = "Toggle diagnostic virtual lines" },
		{
			"<leader>lm",
			telescope_builtin("lsp_document_symbols", {
				show_line = true,
				symbols = { "method", "function" },
			}),
			desc = "Document methods and functions",
		},
		{ "<leader>lo", telescope_builtin("lsp_outgoing_calls"), desc = "Outgoing calls" },
		{ "<leader>lr", vim.lsp.buf.rename, desc = "Rename symbol" },
		{
			"<leader>lt",
			telescope_builtin("lsp_document_symbols", {
				show_line = true,
				ignore_symbols = { "field" },
			}),
			desc = "Document symbols",
		},
		{ "<leader>lT", vim.lsp.buf.type_definition, desc = "Go to type definition" },
		{
			"<leader>lv",
			telescope_builtin("lsp_document_symbols", {
				show_line = true,
				symbols = { "variable" },
			}),
			desc = "Variables",
		},
		{ "<leader>lw", telescope_builtin("lsp_workspace_symbols"), desc = "Workspace symbols" },
		{ "<leader>lx", telescope_builtin("diagnostics"), desc = "Diagnostics in all open buffers" },
		{
			"<leader>ly",
			telescope_builtin("diagnostics", { bufnr = 0 }),
			desc = "Diagnostics in current buffer",
		},
		{ "<leader>lz", telescope_builtin("lsp_references"), desc = "Symbol references" },
	})

	wk.add({
		{ "[", group = "previous" },
		{
			"[d",
			function()
				vim.diagnostic.jump({ count = -1 })
			end,
			desc = "Previous diagnostic",
		},
		{ "]", group = "next" },
		{
			"]d",
			function()
				vim.diagnostic.jump({ count = 1 })
			end,
			desc = "Next diagnostic",
		},
	})

	local function setup_server(server_name)
		local server_opts = vim.tbl_deep_extend("force", {}, lsp_configs.servers[server_name] or {})
		server_opts.capabilities = blink.get_lsp_capabilities(server_opts.capabilities)
		vim.lsp.config(server_name, server_opts)
	end

	mason_lspconfig.setup({
		ensure_installed = lsp_configs.ensure_installed,
		automatic_enable = false,
	})

	for _, server_name in ipairs(lsp_configs.ensure_installed) do
		setup_server(server_name)
		vim.lsp.enable(server_name)
	end
end

return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"mason-org/mason.nvim",
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		"saghen/blink.cmp",
		"j-hui/fidget.nvim",
	},
	config = config,
}
