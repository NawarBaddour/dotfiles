-- INFO: Done
local theme = require("utils.theme")
local base46 = require("utils.base46")

-- TODO: link optionlink to helpOption in treesitter
base46.highlights.add({
	NormalNC = { bg = theme.config.transparent and "none" or { "black", "white", theme.config.dim_inactive } },
	EndOfBuffer = { link = "NonText" },

	Whitespace = { link = "NonText" },

	SpellBad = { sp = "red", undercurl = true },
	SpellCap = { sp = "yellow", undercurl = true },
	SpellLocal = { sp = "blue", undercurl = true },
	SpellRare = { sp = "green", undercurl = true },

	CurSearch = { fg = "darker_black", bg = "red" },
	SnippetTabstop = { bg = { "yellow", "black", 90 } },

	LineNrAbove = { link = "lineNr" },
	LineNrBelow = { link = "lineNr" },

	CursorLineFold = { fg = { "light_grey", "white", 50 } },
	CursorLineSign = { link = "SignColumn" },

	WinBar = { fg = { "orange", 10 } },
	WinBarNC = {
		fg = "light_grey",
		bg = theme.config.transparent and "none" or { "black", "white", theme.config.dim_inactive },
	},

	FloatFooter = { link = "FloatTitle" },

	PmenuKind = { link = "Pmenu" },
	PmenuExtra = { link = "Pmenu" },
	PmenuKindSel = { link = "PmenuSel" },
	PmenuExtraSel = { link = "PmenuSel" },

	MsgArea = { fg = "white" },
	MsgSeparator = { link = "Question" },

	qfLineNr = { fg = "yellow" },

	-- TODO: change cursor (should be supported by version v0.11) and deprecate(delete) TermCursorNC
	TermCursor = { fg = "black", bg = { "orange", 15 }, bold = true },
	TermCursorNC = { fg = "black", bg = "light_grey", bold = true },

	-- TODO: after dap
	debugPC = { bg = "darker_black" },
	debugBreakpoint = { fg = "darker_black", bg = "red" },

	helpHeader = { link = "Title" },
	helpSectionDelim = { link = "helpHeader" },
})

base46.highlights.override({
	Comment = { italic = true },
	Exception = { link = "Keyword" },
	Error = { fg = "red", bg = "none" },

	NonText = { fg = "grey" },
	Conceal = { fg = "grey_fg2" },
	SpecialKey = { fg = "grey_fg2" },

	Visual = { bg = "one_bg2", bold = true },
	Search = { fg = "white", bg = { "cyan", "black", 70 } },
	IncSearch = { fg = "darker_black", bg = "orange" },
	Substitute = { fg = "darker_black", bg = "yellow", italic = true },
	MatchParen = { fg = "orange", bg = "grey", bold = true, link = "" },

	ColorColumn = { bg = "one_bg" },
	Folded = { fg = "white", bg = { "folded", "black", 75 } },

	LineNr = { fg = "light_grey", bg = base46.colors.num_col_bg },
	CursorLineNr = { bg = base46.colors.num_col_bg },

	FoldColumn = { fg = "light_grey" },
	SignColumn = { fg = "light_grey", bg = base46.colors.num_col_bg },

	NormalFloat = { bg = (theme.config.transparent and vim.o.winblend == 0) and "none" or "darker_black" },
	FloatTitle = { fg = "black", bg = "green" },

	Pmenu = { bg = (theme.config.transparent and vim.o.pumblend == 0) and "none" or "one_bg" },
	PmenuSel = { bold = true },
	WildMenu = { link = "PmenuSel" },

	ModeMsg = { bold = true },
	ErrorMsg = { fg = "red", bg = "none", bold = true, italic = true },
	WarningMsg = { fg = "yellow", bold = true },
	Title = { bold = true },

	Directory = { bold = true },
	QuickFixLine = { bg = "one_bg3", bold = true },
})

base46.highlights.polish("catppuccin", "defaults", {
	CursorLineNr = { fg = base46.colors.lavender },
})
