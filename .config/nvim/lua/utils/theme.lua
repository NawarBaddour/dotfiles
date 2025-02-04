local M = {}

local _config = {
	dark = "catppuccin",
	light = "one_light",
	is_light = false,
	transparency = false,
	dim_inactive = 7,
}

function M.reset()
	M.config = vim.deepcopy(_config, true)
end

M.reset()

return M
