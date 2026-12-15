vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/akinsho/bufferline.nvim",
})

local lualine = require("lualine")
local tmux_session = ""

if vim.env.TMUX and vim.fn.executable("tmux") == 1 then
	local function refresh_tmux_session()
		local cmd = { "tmux", "display-message", "-p" }
		if vim.env.TMUX_PANE then
			vim.list_extend(cmd, { "-t", vim.env.TMUX_PANE })
		end
		table.insert(cmd, "#S")
		vim.system(
			cmd,
			{ text = true, timeout = 1000 },
			vim.schedule_wrap(function(result)
				tmux_session = result.code == 0 and vim.trim(result.stdout) or ""
				lualine.refresh({ place = { "statusline" } })
			end)
		)
	end

	vim.api.nvim_create_autocmd({ "FocusGained", "VimResume" }, {
		group = vim.api.nvim_create_augroup("lualine_tmux_session", { clear = true }),
		callback = refresh_tmux_session,
	})
	refresh_tmux_session()
end

lualine.setup({
	options = {
		theme = "auto",
		icons_enabled = true,
		globalstatus = true,
		component_separators = "",
		section_separators = "",
	},
	sections = {
		lualine_a = {},
		lualine_b = {
			"branch",
			{
				"diagnostics",
				sources = { "nvim_diagnostic" },
			},
			{
				function()
					return tmux_session
				end,
				cond = function()
					return tmux_session ~= ""
				end,
			},
		},
		lualine_c = {},
		lualine_x = {
			"filetype",
		},
		lualine_y = {
			"location",
		},
		lualine_z = {
			{ "mode", separator = { left = "", right = "" } },
		},
	},
	inactive_sections = {
		lualine_a = { "filename" },
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {},
		lualine_z = { "location" },
	},
})

vim.opt.mousemoveevent = true
require("bufferline").setup({
	highlights = function(defaults)
		-- Keep the colorscheme's selected-tab colors while adding its underline.
		local generate_name = require("bufferline.highlights").generate_name
		local overrides = {}
		for name, highlight in pairs(defaults.highlights) do
			if highlight.underline then
				local theme = vim.api.nvim_get_hl(0, { name = generate_name(name), link = false, create = false })
				if next(theme) then
					overrides[name] = {
						fg = theme.fg,
						bg = theme.bg or "NONE",
						bold = theme.bold or false,
						italic = theme.italic or false,
						underline = true,
						default = false,
					}
				end
			end
		end
		return overrides
	end,
	options = {
		mode = "buffers",
		themable = true,
		numbers = "none",
		tab_size = 0,
		indicator = { style = "underline" },
		diagnostics = "nvim_lsp",
		diagnostics_indicator = tostring,
		hover = {
			enabled = true,
			delay = 200,
			reveal = { "close" },
		},
		separator_style = { " ", " " },
		offsets = {
			{ filetype = "neo-tree", text = "Explorer", highlight = "NeoTreeNormal", text_align = "left", padding = 1 },
		},
		always_show_bufferline = true,
		enforce_regular_tabs = false,
		show_close_icon = false,
		show_buffer_close_icons = true,
		close_command = "bdelete %d",
		left_mouse_command = "buffer %d",
		middle_mouse_command = "bdelete %d",
		right_mouse_command = "vertical sbuffer %d",
	},
})
