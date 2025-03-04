local notify = require("utils.notify")
local theme = require("utils.theme")

vim.g.base46_cache = vim.fn.stdpath("cache") .. "/base46/"

return {
	{
		"nvchad/ui",

		config = function()
			require("nvchad")
		end,
	},

	{
		"nvchad/base46",
		event = "VeryLazy",

		build = function()
			require("base46").load_all_highlights()
		end,

		init = function()
			local files = vim.fn.glob(vim.g.base46_cache .. "*", true, true)

			if #files == 0 then
				require("base46").load_all_highlights()
			else
				for _, file in ipairs(files) do
					dofile(file)
				end
			end

			theme.config.is_light = vim.o.background == "light"
			theme.config.transparency = vim.api.nvim_get_hl(0, { name = "Normal" }).bg == nil
		end,

		config = function()
			local theme_augroup = vim.api.nvim_create_augroup("nvconfig-theme", { clear = true })

			vim.api.nvim_create_autocmd("User", {
				desc = "Update theme state when changed",
				group = theme_augroup,
				pattern = "ChadrcReload",
				callback = function()
					theme.config.changed = true
					theme.config.is_light = vim.o.background == "light"

					if theme.config.is_light then
						theme.config.light = require("nvconfig").base46.theme
					else
						theme.config.dark = require("nvconfig").base46.theme
					end
				end,
			})

			vim.api.nvim_create_autocmd("VimLeavePre", {
				desc = "Reset theme on exit",
				group = theme_augroup,
				once = true,
				callback = function()
					if theme.config.changed then
						theme.reset()
						require("nvchad.utils").reload()
					end
				end,
			})

			vim.keymap.set("n", "<Leader>tt", function()
				theme.config.transparent = not theme.config.transparent
				require("nvchad.utils").reload()
				notify.toggle("Transparency", theme.config.transparent)
			end, { desc = "[t]oggle [t]ransparency" })

			-- FIX: tabufline toggle should work the same and should be synced if possible
			-- FIX: folded (and others) using is_light
			-- FIX: copy catppuccin (especially bold and italic)
			-- FIX: clean up here (extract functions)
			-- FIX: integrations (especially todo)
			-- FIX: default terminal colors
			-- FIX: syntax highlighting in Command-line window
			-- FIX: react theme
			vim.keymap.set("n", "<Leader>tl", function()
				theme.config.is_light = not theme.config.is_light
				require("nvchad.utils").reload()
				notify.toggle("Light Mode", theme.config.is_light)
			end, { desc = "[t]oggle [l]ight mode" })

			local dim_inactive_desc = "Dim Inactive"

			vim.keymap.set("n", "<C-w>I", function()
				theme.config.dim_inactive = theme.config.dim_inactive + vim.v.count1 * 1
				require("nvchad.utils").reload()
				notify.new_val(dim_inactive_desc, theme.config.dim_inactive)
			end, { desc = "[I]ncrease " .. dim_inactive_desc:lower() })

			vim.keymap.set("n", "<C-w>D", function()
				theme.config.dim_inactive = theme.config.dim_inactive - vim.v.count1 * 1
				require("nvchad.utils").reload()
				notify.new_val(dim_inactive_desc, theme.config.dim_inactive)
			end, { desc = "[D]ecrease " .. dim_inactive_desc:lower() })

			vim.keymap.set("n", "<Leader>sT", function()
				require("nvchad.themes").open()
			end, { desc = "[s]earch [T]hemes" })

			vim.keymap.set("n", "<Leader>rt", function()
				theme.reset()
				require("nvchad.utils").reload()
				notify.info("Theme Reloaded")
			end, { desc = "[r]eload [t]heme" })
		end,
	},

	"nvzone/volt",
}
