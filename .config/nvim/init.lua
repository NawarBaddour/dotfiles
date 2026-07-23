-- INFO: Done
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- TODO: move somewhere else
vim.g.ft_man_folding_enable = 1

-- TODO: move somewhere else
-- TODO: check if running from a nvim terminal using [ -z "$NVIM" ]
-- TODO: run non blocking
vim.api.nvim_create_autocmd("VimEnter", {
	command = ":silent !kitty @ set-spacing padding=0 margin=0",
})

vim.api.nvim_create_autocmd("VimLeavePre", {
	command = ":silent !kitty @ set-spacing padding=default margin=default",
})

-- TODO: https://github.com/uga-rosa/ccc.nvim ?
-- TODO: https://github.com/3rd/image.nvim ?
-- TODO: https://github.com/yetone/avante.nvim ?
-- TODO: https://github.com/andersevenrud/nvim_context_vt ?
-- TODO: https://github.com/danymat/neogen
-- TODO: https://github.com/mhinz/neovim-remote ?
-- TODO: messages line numbers (https://youtu.be/GMS0JvS7W1Y?t=479)
require("config.options")
require("config.keymaps")
require("config.autocmds")

require("config.lazy")

--TODO: check if it's good (highlight tabs)
-- Namespace for tab highlight
local ns = vim.api.nvim_create_namespace("TabHighlight")

-- Highlight group for the virtual overlay
vim.api.nvim_set_hl(0, "TabOverlay", { link = "Folded" })

local function highlight_tab()
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1
	local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]

	-- Clear previous virtual text
	vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)

	if line:sub(col + 1, col + 1) ~= "\t" then
		return
	end

	-- Place virtual text over the tab
	vim.api.nvim_buf_set_extmark(0, ns, row, col, {
		virt_text = { { "\t", "TabOverlay" } },
		virt_text_pos = "overlay", -- critical to draw above Visual
	})
end

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
	callback = highlight_tab,
})
