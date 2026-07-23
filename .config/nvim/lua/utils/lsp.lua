local notify = require("utils.notify")

local M = {}

M.capabilities = {}

local _capabilities = vim.lsp.protocol.make_client_capabilities()

function M.capabilities.add(new)
	_capabilities = vim.tbl_deep_extend("force", _capabilities, new)
end

function M.capabilities.get()
	return _capabilities
end

-- TODO: h grr
M.keymaps = {}

M.keymaps.ufo = {
	NONE = 0,
	CLOSE = 1,
	TRACE = 2,
}

local _keymaps

function M.keymaps.get()
	if not _keymaps then
		local builtin = require("telescope.builtin")

		local function toggle_inlay_hints()
			local state = not vim.lsp.inlay_hint.is_enabled()
			vim.lsp.inlay_hint.enable(state)
			notify.toggle("Inlay Hints", state)
		end

		local function toggle_diagnostic_virt_text()
			local state = not vim.diagnostic.config().virtual_text
			vim.diagnostic.config({ virtual_text = state })
			notify.toggle("Diagnostic Virtual Text", state)
		end

		_keymaps = {
			{
				lhs = "gd",
				callback = builtin.lsp_definitions,
				desc = "[g]o to [d]efinition",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				lhs = "gD",
				callback = vim.lsp.buf.declaration,
				desc = "[g]o to [D]eclaration",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				lhs = "gI",
				callback = builtin.lsp_implementations,
				desc = "[g]o to [I]mplementation",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				lhs = "gr",
				callback = builtin.lsp_references,
				desc = "[g]o to [r]eferences",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				lhs = "gy",
				callback = builtin.lsp_type_definitions,
				desc = "[g]o to t[y]pe definition",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				mode = { "n", "x" },
				lhs = "<Leader>rn",
				callback = vim.lsp.buf.rename,
				desc = "[r]e[n]ame",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				mode = { "n", "x" },
				lhs = "<Leader>ca",
				callback = vim.lsp.buf.code_action,
				desc = "[c]ode [a]ction",
				ufo_trace = M.keymaps.ufo.TRACE,
			},

			{
				lhs = "<Leader>ds",
				callback = builtin.lsp_document_symbols,
				desc = "[d]ocument [s]ymbols",
				ufo_trace = M.keymaps.ufo.CLOSE,
			},

			{
				lhs = "<Leader>ws",
				callback = builtin.lsp_dynamic_workspace_symbols,
				desc = "[w]orkspace [s]ymbols",
				ufo_trace = M.keymaps.ufo.CLOSE,
			},

			{
				lhs = "<Leader>l",
				callback = vim.diagnostic.setloclist,
				desc = "Show diagnostics in [l]ocation list",
				ufo_trace = M.keymaps.ufo.CLOSE,
			},

			{
				lhs = "<Leader>tv",
				callback = toggle_diagnostic_virt_text,
				desc = "[t]oggle diagnostic [v]irtual text",
				ufo_trace = M.keymaps.ufo.NONE,
			},

			{
				lhs = "<Leader>th",
				callback = toggle_inlay_hints,
				desc = "[t]oggle inlay [h]ints",
				ufo_trace = M.keymaps.ufo.NONE,
			},
		}

		for _, keymap in ipairs(_keymaps) do
			keymap.desc = "LSP: " .. keymap.desc
		end
	end

	return _keymaps
end

return M
