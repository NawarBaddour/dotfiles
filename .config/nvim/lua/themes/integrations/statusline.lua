local theme = require("utils.theme")
local base46 = require("utils.base46")

base46.highlights.add({
	StatusLine = { bg = theme.config.transparent and "none" or "statusline_bg" },
	StatusLineNC = { fg = "light_grey", bg = theme.config.transparent and "none" or "statusline_bg" },
})

base46.highlights.override({
	St_LspInfo = { fg = "cyan" },
	St_LspHints = { fg = "teal" },
})
