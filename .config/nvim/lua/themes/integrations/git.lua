local base46 = require("utils.base46")

local diff1_darken = 85
local diff2_darken = diff1_darken - 15

base46.highlights.add({
	diffFile = { fg = "blue", bold = true },
	diffIndexLine = { fg = "orange", bold = true },

	diffLine = { fg = "purple" },
	diffSubname = { fg = "pink" },
})

base46.highlights.override({
	-- TODO: after gitsigns
	diffOldFile = { fg = "red", bg = { "red", "black", diff1_darken }, bold = true },
	diffNewFile = { fg = "green", bg = { "green", "black", diff1_darken }, bold = true },

	DiffAdded = { link = "Added" },
	DiffChanged = { link = "Changed" },
	DiffRemoved = { link = "Removed" },

	DiffAdd = { fg = "none", bg = { "green", "black", diff1_darken } },
	DiffChange = { fg = "none", bg = { "yellow", "black", diff1_darken } },
	DiffDelete = { fg = "none", bg = { "red", "black", diff1_darken } },
	DiffText = { fg = "none", bg = { "yellow", "black", diff2_darken } },
})
