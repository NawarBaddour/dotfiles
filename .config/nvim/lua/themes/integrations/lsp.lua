local base46 = require("utils.base46")

local diagnostics_darken = 90

base46.highlights.add({
	DiagnosticOk = { fg = "green", italic = true },

	DiagnosticSignError = { fg = "red", bg = base46.colors.num_col_bg },
	DiagnosticSignWarn = { fg = "yellow", bg = base46.colors.num_col_bg },
	DiagnosticSignInfo = { fg = "cyan", bg = base46.colors.num_col_bg },
	DiagnosticSignHint = { fg = "teal", bg = base46.colors.num_col_bg },
	DiagnosticSignOk = { fg = "green", bg = base46.colors.num_col_bg },

	DiagnosticUnderlineError = { sp = "red", underline = true },
	DiagnosticUnderlineWarn = { sp = "yellow", underline = true },
	DiagnosticUnderlineInfo = { sp = "cyan", underline = true },
	DiagnosticUnderlineHint = { sp = "teal", underline = true },
	DiagnosticUnderlineOk = { sp = "green", underline = true },

	DiagnosticVirtualTextError = { fg = "red", bg = { "red", "black", diagnostics_darken }, italic = true },
	DiagnosticVirtualTextWarn = { fg = "yellow", bg = { "yellow", "black", diagnostics_darken }, italic = true },
	DiagnosticVirtualTextInfo = { fg = "cyan", bg = { "cyan", "black", diagnostics_darken }, italic = true },
	DiagnosticVirtualTextHint = { fg = "teal", bg = { "teal", "black", diagnostics_darken }, italic = true },
	DiagnosticVirtualTextOk = { fg = "green", bg = { "green", "black", diagnostics_darken }, italic = true },
})

base46.highlights.override({
	LspReferenceText = { bg = "grey" },
	LspReferenceRead = { link = "LspReferenceText" },
	LspReferenceWrite = { link = "LspReferenceText" },

	DiagnosticError = { fg = "red", italic = true },
	DiagnosticWarn = { fg = "yellow", italic = true },
	DiagnosticInfo = { fg = "cyan", italic = true },
	DiagnosticHint = { fg = "teal", italic = true },
})
