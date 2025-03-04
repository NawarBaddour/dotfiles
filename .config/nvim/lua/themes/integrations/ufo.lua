local base46 = require("utils.base46")

base46.highlights.add({
	UfoFoldedFg = { fg = { "folded_text", "white", 40 } },
	UfoPreviewCursorLine = { bg = { "folded", "black", 60 } },
	UfoPreviewVisual = { bg = { "folded", "black", 40 }, bold = true },
})
