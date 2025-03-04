local base46 = require("utils.base46")

vim.schedule(function()
	vim.api.nvim_exec_autocmds("User", { pattern = "ChadrcReload" })
end)

return {
	base46 = base46.get(),

	-- nvdash = { load_on_startup = true }
	-- ui = {
	--       tabufline = {
	--          lazyload = false
	--      }
	--}
}
