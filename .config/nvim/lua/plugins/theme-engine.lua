return {
	dir = "/home/nawar/Projects/nvim-theme-engine",
	dependencies = {
		"tjdevries/colorbuddy.nvim",
		{ dir = "/home/nawar/Projects/nvim-color-blend" },
	},
	opts = function()
		local theme_engine = require("theme-engine")
		vim.keymap.set("n", "`", theme_engine.reload)
	end,
}
