-- INFO: Done
local icons = require("utils.icons")

local foldcolumn = 1

vim.o.tabstop = 4
vim.o.shiftwidth = 0
vim.o.softtabstop = 0
vim.o.expandtab = false
vim.o.smarttab = true
vim.o.autoindent = true

vim.o.number = true
vim.o.relativenumber = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.updatetime = 250
vim.o.timeoutlen = 300

vim.o.mouse = "a"

vim.o.scrolloff = 999
vim.o.undofile = true
vim.o.clipboard = "unnamedplus"
vim.o.virtualedit = "block"

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.cursorline = true
vim.o.showmode = false
vim.o.inccommand = "split"
vim.o.signcolumn = "yes"

-- TODO: remove for documentation(K)?
vim.o.breakindent = true
vim.o.showbreak = icons.rightwards_arrow_with_hook .. " "
vim.opt.whichwrap:append({
	b = true,
	s = true,
	h = true,
	l = true,
	["<"] = true,
	[">"] = true,
	["~"] = true,
	["["] = true,
	["]"] = true,
})

vim.o.list = true
vim.opt.listchars:append({
	tab = icons.right_pointing_double_angle .. " ",
	nbsp = icons.open_box,
	lead = " ",
	multispace = icons.middle_dot,
	trail = icons.middle_dot,
	extends = icons.horizontal_ellipsis,
	precedes = icons.horizontal_ellipsis,
	conceal = icons.conceal,
})

-- TODO: comments fold
vim.o.foldlevel = 99
vim.o.foldcolumn = tostring(foldcolumn)
vim.opt.diffopt:append("foldcolumn:" .. foldcolumn)
vim.opt.fillchars:append({
	fold = " ",
	foldopen = icons.chevron_down,
	foldclose = icons.chevron_right,
	foldsep = " ",
	msgsep = icons.box_drawings_light_horizontal,
	lastline = ".",
	diff = " ",
	eob = " ",
})
