local M = {}

local function notify(msg, level)
	if vim.in_fast_event() then
		return vim.schedule(function()
			notify(msg, level)
		end)
	end

	vim.notify(msg, level)
end

function M.error(msg)
	notify(msg, vim.log.levels.ERROR)
end

function M.info(msg)
	notify(msg, vim.log.levels.INFO)
end

function M.new_val(name, val)
	M.info(name .. ": " .. val)
end

function M.toggle(name, state)
	M.new_val(name, state and "On" or "Off")
end

return M
