-- INFO: Done
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- TODO: https://github.com/mhinz/neovim-remote ?
-- TODO: messages line numbers (https://youtu.be/GMS0JvS7W1Y?t=479)
require("config.options")
require("config.keymaps")
require("config.autocmds")

require("config.lazy")
