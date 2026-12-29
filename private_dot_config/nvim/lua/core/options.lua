local g = vim.g
local o = vim.opt

-- More natural split opening.
o.splitbelow = true
o.splitright = true

o.timeoutlen = 500
o.cursorline = true

o.cmdheight = 0
o.shortmess = "nocI"
o.showcmd = true -- Show leader key

-- Tabs behaviour
o.expandtab = true -- On pressing tab, insert 2 spaces
o.tabstop = 2 -- show existing tab with 2 spaces width
o.softtabstop = 2
o.shiftwidth = 2 -- when indenting with '>', use 2 spaces width

-- Toggle Hybrid Numbers in insert and normal mode
o.relativenumber = true
o.number = true -- Show line numbers

o.swapfile = false
o.backup = false
o.writebackup = false

o.textwidth = 80
o.formatoptions = o.formatoptions + "t"
o.colorcolumn = o.colorcolumn + "+1"
o.showmatch = true
o.ffs = "unix"

-- Folding (keep all folds open by default; nvim-ufo handles fold providers)
o.foldcolumn = "1"
o.foldlevel = 99
o.foldlevelstart = 99
o.foldenable = true

-- #FINDING FILES
-- Use the `:find` command to fuzzy search files in the working directory
-- The `:b` command can also be used to do the same for open buffers

-- Search all subfolders
o.path = o.path + "**"

o.termguicolors = true -- enable 24-bit TUI colours

-- Display matching files on tab complete
o.wildmenu = true

-- Ignore node_modules and images from search results
o.wildignore = o.wildignore
	+ "**/node_modules/**,**/dist/**,**_site/**,*.swp,*.png,*.jpg,*.gif,*.webp,*webm,*.ogg,*.dng,*.jpeg,*.map,*.woff*"

-- Show Invisibles
-- o.list = true
-- o.listchars = "tab:→→,eol:¬,space:."
o.list = true
o.listchars = {
	tab = "⟩ ",
	trail = "+",
	precedes = "<",
	extends = ">",
	space = "·",
	nbsp = "␣",
	leadmultispace = "│ ",
	multispace = "│ ",
}
local function update_lead()
	local lcs = vim.opt_local.listchars:get()
	local tab = vim.fn.str2list(lcs.tab)
	local space = vim.fn.str2list(lcs.multispace or lcs.space)
	local lead = { tab[1] }
	for i = 1, vim.bo.tabstop - 1 do
		lead[#lead + 1] = space[i % #space + 1]
	end
	vim.opt_local.listchars:append({ leadmultispace = vim.fn.list2str(lead) })
end
vim.api.nvim_create_autocmd("OptionSet", { pattern = { "listchars", "tabstop", "filetype" }, callback = update_lead })
vim.api.nvim_create_autocmd("VimEnter", { callback = update_lead, once = true })

-- Automatically hide buffer with unsaved changes without showing warning
o.hidden = true

-- Treat all numbers as decimal regardless of whether they are padded with zeros
o.nrformats = ""

-- Change case sensitivity behaviour
o.ignorecase = true -- needed for smartcase to work
o.smartcase = true -- make searches case insensitive except if uppercase charater is present

o.updatetime = 100

o.complete = o.complete + "kspell" -- Enable word completion
o.completeopt = "menu,menuone,noselect"

local function first_executable(candidates)
	for _, candidate in ipairs(candidates) do
		if candidate and candidate ~= "" and vim.fn.executable(candidate) == 1 then
			return candidate
		end
	end
end

local shell = first_executable({
	"/bin/bash",
	vim.env.SHELL,
	vim.fn.has("win32") == 1 and "pwsh" or nil,
	vim.fn.has("win32") == 1 and "powershell" or nil,
})

if shell then
	o.shell = shell
	vim.env.SHELL = shell
end

g.loaded_matchit = 1 -- Disable matchit plugin

-- Disable Netrw
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

-- Disable python2 provider
g.loaded_python_provider = 0
g.python_host_prog = ""
