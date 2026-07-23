return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	-- TODO: dependency?
	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		config = function()
			-- TODO: consider nvim-next
			local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")

			vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move)
			vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite)

			vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
			vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
			vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
			vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })

			require("nvim-treesitter-textobjects").setup({
				-- FIX: select causes startuptime due to checking if the queries are available!
				select = {
					lookahead = true,
				},
				move = {
					set_jumps = true,
				},
			})

			-- TODO: add entire buffer text object (preferably outside treesitter)
			vim.keymap.set({ "x", "o" }, "ao", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
			end, { desc = "sc[o]pe" })
			vim.keymap.set({ "x", "o" }, "ic", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
			end, { desc = "[i]nner [c]lass" })
			vim.keymap.set({ "x", "o" }, "ac", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
			end, { desc = "[c]lass" })
			vim.keymap.set({ "x", "o" }, "im", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
			end, { desc = "[i]nner [m]ethod" })
			vim.keymap.set({ "x", "o" }, "am", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
			end, { desc = "[m]ethod" })
			vim.keymap.set({ "x", "o" }, "if", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@call.inner", "textobjects")
			end, { desc = "[i]nner [f]unction call" })
			vim.keymap.set({ "x", "o" }, "af", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@call.outer", "textobjects")
			end, { desc = "[f]unction call" })
			vim.keymap.set({ "x", "o" }, "il", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@loop.inner", "textobjects")
			end, { desc = "[i]nner [l]oop" })
			vim.keymap.set({ "x", "o" }, "al", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@loop.outer", "textobjects")
			end, { desc = "[l]oop" })
			vim.keymap.set({ "x", "o" }, "ii", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@conditional.inner", "textobjects")
			end, { desc = "[i]nner [i]f statement" })
			vim.keymap.set({ "x", "o" }, "ai", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@conditional.outer", "textobjects")
			end, { desc = "[i]f statement" })
			vim.keymap.set({ "x", "o" }, "ia", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@parameter.inner", "textobjects")
			end, { desc = "[i]nner [a]rgument" })
			vim.keymap.set({ "x", "o" }, "aa", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@parameter.outer", "textobjects")
			end, { desc = "[a]rgument" })
			vim.keymap.set({ "x", "o" }, "in", function()
				require("nvim-treesitter-textobjects.select").select_textobject("@comment.inner", "textobjects")
			end, { desc = "[i]nner comme[n]t" })

			-- TODO: swap word and WORD?
			vim.keymap.set({ "n", "x", "o" }, "<leader>nc", function()
				require("nvim-treesitter-textobjects.swap").swap_next("@class.outer")
			end, { desc = "swap [n]ext [c]lass" })
			vim.keymap.set({ "n", "x", "o" }, "<leader>nm", function()
				require("nvim-treesitter-textobjects.swap").swap_next("@function.outer")
			end, { desc = "swap [n]ext [m]ethod" })
			vim.keymap.set({ "n", "x", "o" }, "<leader>na", function()
				require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
			end, { desc = "swap [n]ext [a]rgument" })

			vim.keymap.set({ "n", "x", "o" }, "<leader>pc", function()
				require("nvim-treesitter-textobjects.swap").swap_previous("@class.outer")
			end, { desc = "swap [p]revious [c]lass" })
			vim.keymap.set({ "n", "x", "o" }, "<leader>pm", function()
				require("nvim-treesitter-textobjects.swap").swap_previous("@function.outer")
			end, { desc = "swap [p]revious [m]ethod" })
			vim.keymap.set({ "n", "x", "o" }, "<leader>pa", function()
				require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.inner")
			end, { desc = "swap [p]revious [a]rgument" })

			vim.keymap.set({ "n", "x", "o" }, "]c", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
			end, { desc = "Next [c]lass start" })
			vim.keymap.set({ "n", "x", "o" }, "]m", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
			end, { desc = "Next [m]ethod start" })
			vim.keymap.set({ "n", "x", "o" }, "]f", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@call.outer", "textobjects")
			end, { desc = "Next [f]unction call start" })
			vim.keymap.set({ "n", "x", "o" }, "]l", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@loop.outer", "textobjects")
			end, { desc = "Next [l]oop start" })
			vim.keymap.set({ "n", "x", "o" }, "]i", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@conditional.outer", "textobjects")
			end, { desc = "Next [i]f statement start" })
			vim.keymap.set({ "n", "x", "o" }, "]a", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@parameter.outer", "textobjects")
			end, { desc = "Next [a]rgument start" })
			vim.keymap.set({ "n", "x", "o" }, "]n", function()
				require("nvim-treesitter-textobjects.move").goto_next_start("@comment.outer", "textobjects")
			end, { desc = "Next comme[n]t start" })

			vim.keymap.set({ "n", "x", "o" }, "]C", function()
				require("nvim-treesitter-textobjects").goto_next_end("@class.outer", "textobjects")
			end, { desc = "Next [C]lass end" })
			vim.keymap.set({ "n", "x", "o" }, "]M", function()
				require("nvim-treesitter-textobjects").goto_next_end("@function.outer", "textobjects")
			end, { desc = "Next [M]ethod end" })
			vim.keymap.set({ "n", "x", "o" }, "]F", function()
				require("nvim-treesitter-textobjects").goto_next_end("@call.outer", "textobjects")
			end, { desc = "Next [F]unction call end" })
			vim.keymap.set({ "n", "x", "o" }, "]L", function()
				require("nvim-treesitter-textobjects").goto_next_end("@loop.outer", "textobjects")
			end, { desc = "Next [L]oop end" })
			vim.keymap.set({ "n", "x", "o" }, "]I", function()
				require("nvim-treesitter-textobjects").goto_next_end("@conditional.outer", "textobjects")
			end, { desc = "Next [I]f statement end" })
			vim.keymap.set({ "n", "x", "o" }, "]A", function()
				require("nvim-treesitter-textobjects").goto_next_end("@parameter.outer", "textobjects")
			end, { desc = "Next [A]rgument end" })
			vim.keymap.set({ "n", "x", "o" }, "]N", function()
				require("nvim-treesitter-textobjects").goto_next_end("@comment.outer", "textobjects")
			end, { desc = "Next comme[N]t end" })

			vim.keymap.set({ "n", "x", "o" }, "[c", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@class.outer", "textobjects")
			end, { desc = "Previous [c]lass start" })
			vim.keymap.set({ "n", "x", "o" }, "[m", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@function.outer", "textobjects")
			end, { desc = "Previous [m]ethod start" })
			vim.keymap.set({ "n", "x", "o" }, "[f", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@call.outer", "textobjects")
			end, { desc = "Previous [f]unction call start" })
			vim.keymap.set({ "n", "x", "o" }, "[l", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@loop.outer", "textobjects")
			end, { desc = "Previous [l]oop start" })
			vim.keymap.set({ "n", "x", "o" }, "[i", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@conditional.outer", "textobjects")
			end, { desc = "Previous [i]f statement start" })
			vim.keymap.set({ "n", "x", "o" }, "[a", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@parameter.outer", "textobjects")
			end, { desc = "Previous [a]rgument start" })
			vim.keymap.set({ "n", "x", "o" }, "[n", function()
				require("nvim-treesitter-textobjects").goto_previous_start("@comment.outer", "textobjects")
			end, { desc = "Previous comme[n]t start" })

			vim.keymap.set({ "n", "x", "o" }, "[C", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@class.outer", "textobjects")
			end, { desc = "Previous [C]lass end" })
			vim.keymap.set({ "n", "x", "o" }, "[M", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@function.outer", "textobjects")
			end, { desc = "Previous [M]ethod end" })
			vim.keymap.set({ "n", "x", "o" }, "[F", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@call.outer", "textobjects")
			end, { desc = "Previous [F]unction call end" })
			vim.keymap.set({ "n", "x", "o" }, "[L", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@loop.outer", "textobjects")
			end, { desc = "Previous [L]oop end" })
			vim.keymap.set({ "n", "x", "o" }, "[I", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@conditional.outer", "textobjects")
			end, { desc = "Previous [I]f statement end" })
			vim.keymap.set({ "n", "x", "o" }, "[A", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@parameter.outer", "textobjects")
			end, { desc = "Previous [A]rgument end" })
			vim.keymap.set({ "n", "x", "o" }, "[N", function()
				require("nvim-treesitter-textobjects").goto_previous_end("@comment.outer", "textobjects")
			end, { desc = "Previous comme[N]t end" })
		end,
	},
	opts = {
		ensure_installed = {
			"bash",
			"c",
			"printf",
			"diff",
			"gitignore",
			"html",
			"json",
			"lua",
			"luadoc",
			"markdown",
			"markdown_inline",
			"query",
			"vim",
			"vimdoc",
		},
		auto_install = true,
		highlight = { enable = true },
		indent = { enable = true },
		incremental_selection = {
			enable = true,
			keymaps = {
				init_selection = "<A-u>",
				node_incremental = "<A-u>",
				scope_incremental = "<A-S-u>",
				node_decremental = "<A-d>",
			},
		},
	},
}
