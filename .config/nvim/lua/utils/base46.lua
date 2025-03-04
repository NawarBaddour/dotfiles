local theme = require("utils.theme")

local M = {
	colors = {
		lavender = "#B4BEFE",
		flamingo = "#F2CDCD",
	},
}

M.highlights = {}

local _highlights

function M.highlights.add(new)
	_highlights.hl_add = vim.tbl_extend("force", _highlights.hl_add or {}, new)
end

function M.highlights.override(new)
	_highlights.hl_override = vim.tbl_extend("force", _highlights.hl_override or {}, new)
end

function M.highlights.polish(theme_name, section_name, new)
	_highlights.changed_themes = _highlights.changed_themes or {}
	_highlights.changed_themes[theme_name] = _highlights.changed_themes[theme_name] or {}
	_highlights.changed_themes[theme_name].polish_hl = _highlights.changed_themes[theme_name].polish_hl or {}

	_highlights.changed_themes[theme_name].polish_hl[section_name] =
		vim.tbl_extend("force", _highlights.changed_themes[theme_name].polish_hl[section_name] or {}, new)
end

M.integrations = {}

local _integrations

function M.integrations.add(new)
	table.insert(_integrations, new)
end

function M.get()
	M.colors.num_col_bg = theme.config.transparent and "none" or "one_bg2"

	local _theme = {
		theme = theme.config.is_light and theme.config.light or theme.config.dark,
		theme_toggle = { theme.config.dark, theme.config.light },
		transparency = theme.config.transparent,
	}

	_integrations = {}

	_highlights = {
		changed_themes = {
			all = {
				base_30 = {
					folded = "#7763B5",
					folded_text = "#9C98FE",
				},
			},

			catppuccin = {
				base_30 = {
					one_bg2 = "#313244",
					light_grey = "#6C7086",
					lavender = M.colors.lavender,
				},

				base_16 = {
					base05 = "#CCD3E1",
				},
			},
		},
	}

	for _, integration in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lua/themes/integrations/*", true, true)) do
		dofile(integration)
	end

	return vim.tbl_extend("keep", _theme, { integrations = _integrations }, _highlights)
end

return M
