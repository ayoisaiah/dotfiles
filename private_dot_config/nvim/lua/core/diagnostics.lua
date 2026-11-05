vim.diagnostic.config({
	severity_sort = true,
	update_in_insert = false,
	float = { source = "always", border = "rounded" },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "❌",
			[vim.diagnostic.severity.WARN] = "⚠️",
			[vim.diagnostic.severity.HINT] = "🟢",
			[vim.diagnostic.severity.INFO] = "ℹ️",
		},
	},
})

local warnings_hidden = false

local function toggle_diagnostics_menu()
	local bufnr = vim.api.nvim_get_current_buf()
	local items = {
		{
			label = warnings_hidden and "Show Warnings (All Levels)" or "Hide Warnings (Show Errors Only)",
			action = function()
				warnings_hidden = not warnings_hidden
				vim.diagnostic.config({
					virtual_text = warnings_hidden and { severity = { min = vim.diagnostic.severity.ERROR } } or true,
					signs = warnings_hidden and { severity = { min = vim.diagnostic.severity.ERROR } } or {
						text = {
							[vim.diagnostic.severity.ERROR] = "❌",
							[vim.diagnostic.severity.WARN] = "⚠️",
							[vim.diagnostic.severity.HINT] = "🟢",
							[vim.diagnostic.severity.INFO] = "ℹ️",
						},
					},
				})
				vim.notify("Diagnostics: " .. (warnings_hidden and "Errors only" or "All levels"), vim.log.levels.INFO)
			end,
		},
		{
			label = "Toggle All Diagnostics (Current Buffer)",
			action = function()
				local is_enabled = vim.diagnostic.is_enabled({ bufnr = bufnr })
				vim.diagnostic.enable(not is_enabled, { bufnr = bufnr })
				vim.notify("Buffer diagnostics: " .. (not is_enabled and "Enabled" or "Disabled"), vim.log.levels.INFO)
			end,
		},
	}

	-- Add active LSP clients attached to this buffer
	local clients = vim.lsp.get_clients({ bufnr = bufnr })
	for _, client in ipairs(clients) do
		local ok, ns = pcall(vim.lsp.diagnostic.get_namespace, client.id)
		if ok and ns then
			local is_on = vim.diagnostic.is_enabled({ bufnr = bufnr, ns_id = ns })
			table.insert(items, {
				label = string.format("[%s] LSP: %s", is_on and "ON" or "OFF", client.name),
				action = function()
					vim.diagnostic.enable(not is_on, { bufnr = bufnr, ns_id = ns })
					vim.notify(
						string.format("%s diagnostics: %s", client.name, not is_on and "ON" or "OFF"),
						vim.log.levels.INFO
					)
				end,
			})
		end
	end

	-- Add non-LSP diagnostic namespaces (like nvim-lint) active in this buffer
	local lsp_ns_set = {}
	for _, client in ipairs(clients) do
		local ok, ns = pcall(vim.lsp.diagnostic.get_namespace, client.id)
		if ok and ns then
			lsp_ns_set[ns] = true
		end
	end

	for ns_id, ns_info in pairs(vim.diagnostic.get_namespaces()) do
		if not lsp_ns_set[ns_id] then
			local buf_diags = vim.diagnostic.get(bufnr, { namespace = ns_id })
			if #buf_diags > 0 or not vim.diagnostic.is_enabled({ bufnr = bufnr, ns_id = ns_id }) then
				local is_on = vim.diagnostic.is_enabled({ bufnr = bufnr, ns_id = ns_id })
				local display_name = ns_info.name or tostring(ns_id)
				table.insert(items, {
					label = string.format("[%s] Tool: %s", is_on and "ON" or "OFF", display_name),
					action = function()
						vim.diagnostic.enable(not is_on, { bufnr = bufnr, ns_id = ns_id })
						vim.notify(
							string.format("%s diagnostics: %s", display_name, not is_on and "ON" or "OFF"),
							vim.log.levels.INFO
						)
					end,
				})
			end
		end
	end

	vim.ui.select(items, {
		prompt = "Diagnostic Tools & Filters:",
		format_item = function(item)
			return item.label
		end,
	}, function(choice)
		if choice then
			choice.action()
		end
	end)
end

vim.api.nvim_create_user_command("ToggleDiag", toggle_diagnostics_menu, { desc = "Toggle diagnostics / tools menu" })
vim.keymap.set("n", "<leader>lD", toggle_diagnostics_menu, { desc = "Toggle diagnostics / warnings" })

