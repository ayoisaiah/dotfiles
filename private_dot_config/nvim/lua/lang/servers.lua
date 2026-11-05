local M = {}

M.ensure_installed = {
	"lua_ls",
	"jsonls",
	"rust_analyzer",
	"gopls",
	"html",
	"ts_ls",
	"jqls",
	"bashls",
	"marksman",
	"ltex_plus",
	"vale_ls",
	"cssls",
	"sqlls",
	"yamlls",
}

local function prose_root(...)
	local markers = { ... }

	return function(bufnr, on_dir)
		local bufname = vim.api.nvim_buf_get_name(bufnr)
		if bufname == "" then
			return
		end

		local marker = vim.fs.find(markers, {
			path = vim.fs.dirname(vim.fs.normalize(bufname)),
			upward = true,
		})[1]

		if marker then
			on_dir(vim.fs.dirname(marker))
		end
	end
end

M.servers = {
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = { globals = { "vim" } },
				workspace = { checkThirdParty = false },
				telemetry = { enabled = false },
			},
		},
	},
	gopls = {
		settings = {
			gopls = {
				gofumpt = true,
				codelenses = {
					gc_details = false,
					generate = true,
					regenerate_cgo = true,
					run_govulncheck = true,
					test = true,
					tidy = true,
					upgrade_dependency = true,
					vendor = true,
				},
				hints = {
					assignVariableTypes = false,
					compositeLiteralFields = false,
					compositeLiteralTypes = false,
					constantValues = false,
					functionTypeParameters = false,
					parameterNames = false,
					rangeVariableTypes = false,
				},
				analyses = {
					nilness = true,
					unusedparams = true,
					unusedwrite = true,
					useany = true,
					unreachable = true,
					modernize = true,
					stylecheck = true,
					appends = true,
					asmdecl = true,
					assign = true,
					atomic = true,
					bools = true,
					buildtag = true,
					cgocall = true,
					composite = true,
					contextcheck = true,
					deba = true,
					atomicalign = true,
					composites = true,
					copylocks = true,
					deepequalerrors = true,
					defers = true,
					deprecated = true,
					directive = true,
					embed = true,
					errorsas = true,
					fillreturns = true,
					framepointer = true,
					gofix = true,
					hostport = true,
					infertypeargs = true,
					lostcancel = true,
					httpresponse = true,
					ifaceassert = true,
					loopclosure = true,
					nilfunc = true,
					nonewvars = true,
					noresultvalues = true,
					printf = true,
					shadow = true,
					shift = true,
					sigchanyzer = true,
					simplifycompositelit = true,
					simplifyrange = true,
					simplifyslice = true,
					slog = true,
					sortslice = true,
					stdmethods = true,
					stdversion = true,
					stringintconv = true,
					structtag = true,
					testinggoroutine = true,
					tests = true,
					timeformat = true,
					unmarshal = true,
					unsafeptr = true,
					unusedfunc = true,
					unusedresult = true,
					waitgroup = true,
					yield = true,
					unusedvariable = true,
				},
				usePlaceholders = true,
				completeUnimported = true,
				staticcheck = false,
				directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
				semanticTokens = true,
			},
		},
	},
	cssls = {
		settings = {
			css = { validate = true, lint = { unknownAtRules = "ignore" } },
			scss = { validate = true, lint = { unknownAtRules = "ignore" } },
		},
	},
	ts_ls = {
		init_options = {
			preferences = {
				disableSuggestions = true,
			},
		},
	},
	solargraph = {
		init_options = { formatting = false },
		settings = { solargraph = { diagnostics = false } },
	},
	ltex_plus = {
		filetypes = { "markdown", "text", "gitcommit" },
		root_dir = prose_root(".ltex", ".ltex-ls-plus"),
		single_file_support = false,
		settings = {
			ltex = {
				dictionary = {
					["en-US"] = require("lang.markdown").spell_words(),
				},
				enabled = { "markdown", "text", "gitcommit" },
				language = "en-US",
			},
		},
	},
	vale_ls = {
		filetypes = { "markdown", "text" },
		root_dir = prose_root(".vale.ini", "vale.ini"),
		single_file_support = false,
	},
	emmet_language_server = {
		filetypes = {
			"css",
			"html",
			"markdown",
			"javascript",
			"javascriptreact",
			"scss",
			"pug",
			"typescriptreact",
			"typescript",
		},
	},
	marksman = {
		filetypes = { "markdown", "markdown.mdx", "mdx" },
	},
}

return M
