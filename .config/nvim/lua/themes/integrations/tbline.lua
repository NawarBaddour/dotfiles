local theme = require("utils.theme")
local base46 = require("utils.base46")

base46.highlights.add({
	TabLine = { fg = "light_grey", bg = theme.config.transparent and "none" or "black2" },
	TabLineSel = { fg = "white", bg = theme.config.transparent and "none" or "black" },
	TabLineFill = { link = "TabLine" },
})
