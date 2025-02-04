local theme = require("utils.theme")
-- TODO: link optionlink to helpOption in treesitter

local num_col_bg = theme.config.transparency and "none" or "one_bg2"

local lavender = "#B4BEFE"
local flamingo = "#F2CDCD"

local diagnostics_darken_percentage = 90
local diff1_darken_percentage = 85
local diff2_darken_percentage = diff1_darken_percentage - 15

vim.schedule(function()
	vim.api.nvim_exec_autocmds("User", { pattern = "ChadrcReload" })
end)

return {
	base46 = {
		theme = theme.config.is_light and theme.config.light or theme.config.dark,
		theme_toggle = { theme.config.dark, theme.config.light },
		transparency = theme.config.transparency,

		integrations = {
			"semantic_tokens",
			"todo",
			"dap",
		},

		hl_add = {
			["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
			["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },

			["@string.special.url"] = { link = "Tag" },

			["@constructor.lua"] = { link = "@constructor" },

			NormalNC = {
				bg = not theme.config.transparency and { "black", "white", theme.config.dim_inactive } or "none",
			},
			EndOfBuffer = { link = "NonText" },

			CursorLineSign = { link = "SignColumn" },
			CursorLineFold = { link = "FoldColumn" },

			CurSearch = { fg = "darker_black", bg = "red" },

			qfLineNr = { fg = "yellow" },

			helpHeader = { link = "Title" },
			helpSectionDelim = { link = "helpHeader" },

			DiagnosticSignError = { fg = "red", bg = num_col_bg },
			DiagnosticSignWarn = { fg = "yellow", bg = num_col_bg },
			DiagnosticSignInfo = { fg = "cyan", bg = num_col_bg },
			DiagnosticSignHint = { fg = "teal", bg = num_col_bg },

			DiagnosticUnderlineError = { sp = "red", underline = true },
			DiagnosticUnderlineWarn = { sp = "yellow", underline = true },
			DiagnosticUnderlineInfo = { sp = "cyan", underline = true },
			DiagnosticUnderlineHint = { sp = "teal", underline = true },

			DiagnosticVirtualTextError = {
				fg = "red",
				bg = { "red", "black", diagnostics_darken_percentage },
				italic = true,
			},
			DiagnosticVirtualTextWarn = {
				fg = "yellow",
				bg = { "yellow", "black", diagnostics_darken_percentage },
				italic = true,
			},
			DiagnosticVirtualTextInfo = {
				fg = "cyan",
				bg = { "cyan", "black", diagnostics_darken_percentage },
				italic = true,
			},
			DiagnosticVirtualTextHint = {
				fg = "teal",
				bg = { "teal", "black", diagnostics_darken_percentage },
				italic = true,
			},

			UfoFoldedFg = { fg = { "folded_text", "white", 40 } },
			UfoPreviewCursorLine = { bg = { "folded", "black", 60 } },
			UfoPreviewVisual = { bg = { "folded", "black", 40 }, bold = true },
		},

		hl_override = {
			Include = { link = "Keyword" },
			Define = { link = "Function" },

			Comment = { italic = true },
			Structure = { link = "Type" },
			Conditional = { italic = true },
			Exception = { link = "Keyword" },
			Operator = { link = "Special" },

			Error = { fg = "red", bg = "none" },
			Tag = { fg = "blue", sp = "blue", underline = true },
			-- TODO: after todocomments
			Todo = { fg = "black", bg = "orange", bold = true },

			["@module"] = { italic = true },
			["@keyword.directive.define"] = { link = "Define" },

			["@comment"] = { link = "Comment" },
			["@keyword.conditional"] = { link = "Conditional" },
			["@keyword.exception"] = { link = "Exception" },

			["@variable.builtin"] = { link = "@variable.parameter" },
			["@function.builtin"] = { link = "@constant.builtin" },
			["@lsp.type.variable"] = { link = "" },

			["@operator"] = { link = "Operator" },
			["@keyword.operator"] = { link = "Operator" },
			["@keyword.conditional.ternary"] = { link = "Operator" },

			["@markup.heading"] = { bold = true },
			["@markup.link"] = { link = "Tag" },

			NonText = { fg = "grey" },
			SpecialKey = { fg = "grey_fg2" },

			SignColumn = { bg = num_col_bg },
			LineNr = { fg = "light_grey", bg = num_col_bg },
			CursorLineNr = { bg = num_col_bg },

			Visual = { bg = "one_bg2", bold = true },

			Search = { fg = "white", bg = { "cyan", "black", 70 } },
			IncSearch = { fg = "darker_black", bg = "orange" },
			Substitute = { fg = "darker_black", bg = "Yellow" },

			MatchParen = { fg = "orange", bg = "grey", bold = true, link = "" },

			Folded = { fg = "white", bg = { "folded", "black", 75 } },
			FoldColumn = { fg = "light_grey", bg = "none" },

			ModeMsg = { bold = true },
			ErrorMsg = { fg = "red", bg = "none", bold = true, italic = true },
			WarningMsg = { fg = "yellow" },

			Title = { bold = true },
			QuickFixLine = { bg = "one_bg3", bold = true },

			-- TODO: after gitsigns
			DiffAdd = { fg = "none", bg = { "green", "black", diff1_darken_percentage } },
			DiffChange = { fg = "none", bg = { "yellow", "black", diff1_darken_percentage } },
			DiffDelete = { fg = "none", bg = { "red", "black", diff1_darken_percentage } },
			DiffText = { fg = "none", bg = { "yellow", "black", diff2_darken_percentage } },

			PmenuSel = { bold = true },
			WildMenu = { link = "PmenuSel" },

			LspReferenceText = { bg = "grey" },
			LspReferenceRead = { link = "LspReferenceText" },
			LspReferenceWrite = { link = "LspReferenceText" },

			DiagnosticInfo = { fg = "cyan" },
			DiagnosticHint = { fg = "teal" },

			St_LspInfo = { fg = "cyan" },
			St_LspHints = { fg = "teal" },
		},

		changed_themes = {
			all = {
				base_30 = {
					folded = "#7763B5",
					folded_text = "#9C98FE",
				},
			},

			catppuccin = {
				base_30 = {
					one_bg2 = "#313244",
					light_grey = "#6C7086",
					lavender = lavender,
				},

				base_16 = {
					base05 = "#CCD3E1",
				},

				polish_hl = {
					defaults = {
						CursorLineNr = { fg = lavender },
					},

					treesitter = {
						["@module"] = { fg = lavender },

						["@variable"] = { link = "Variable" },
						["@property"] = { fg = lavender },
						["@variable.member"] = { link = "@property" },

						["@constructor.lua"] = { fg = flamingo },
					},
				},
			},
		},
	},

	-- nvdash = { load_on_startup = true }
	-- ui = {
	--       tabufline = {
	--          lazyload = false
	--      }
	--}
}
