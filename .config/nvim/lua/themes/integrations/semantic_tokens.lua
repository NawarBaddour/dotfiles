local base46 = require("utils.base46")

base46.integrations.add("semantic_tokens")

base46.highlights.add({
	["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
	["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
})

base46.highlights.override({
	["@lsp.type.variable"] = { link = "" },
})
