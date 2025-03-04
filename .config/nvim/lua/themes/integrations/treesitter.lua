local base46 = require("utils.base46")

base46.highlights.add({
	["@string.documentation"] = { link = "Special" },
	["@string.special.path"] = { link = "Special" },
	["@string.special.url"] = { link = "Tag" },

	["@constructor.lua"] = { link = "@constructor" },
	["@markup.link.vimdoc"] = { fg = "blue", bold = true, underline = true },
})

base46.highlights.override({
	["@module"] = { italic = true },
	["@keyword.directive.define"] = { link = "Define" },

	["@comment"] = { link = "Comment" },
	["@keyword.conditional"] = { link = "Conditional" },
	["@keyword.exception"] = { link = "Exception" },

	["@variable.builtin"] = { link = "@variable.parameter" },
	["@function.builtin"] = { link = "@constant.builtin" },

	["@operator"] = { link = "Operator" },
	["@keyword.operator"] = { link = "Operator" },
	["@keyword.conditional.ternary"] = { link = "Operator" },

	["@markup.heading"] = { bold = true },
	["@markup.link"] = { link = "Tag" },
})

base46.highlights.polish("catppuccin", "treesitter", {
	["@module"] = { fg = base46.colors.lavender },

	["@variable"] = { link = "Variable" },
	["@property"] = { fg = base46.colors.lavender },
	["@variable.member"] = { link = "@property" },

	["@string.documentation"] = { link = "DiagnosticHint" },

	["@constructor.lua"] = { fg = base46.colors.flamingo },
})
