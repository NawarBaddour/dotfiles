-- INFO: Done
local base46 = require("utils.base46")

base46.highlights.override({
	Include = { link = "Keyword" },
	Define = { link = "Function" },

	Structure = { link = "Type" },
	Statement = { link = "Keyword" },
	Conditional = { italic = true },
	Label = { italic = true },
	Operator = { link = "Special" },

	Tag = { fg = "blue", bold = true },
	-- TODO: after todocomments
	Todo = { fg = "black", bg = "orange", bold = true },
})
