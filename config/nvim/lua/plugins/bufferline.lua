return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			mode = "buffers",
			themable = true,
			numbers = "ordinal",
			close_command = "bdelete! %d",
			right_mouse_command = "bdelete! %d",
			left_mouse_command = "buffer %d",
			middle_mouse_command = nil,
			indicator = {
				style = "icon",
			},
			buffer_close_icon = "󰅙",
			modified_icon = "󰏫",
			close_icon = "󱎘",
			max_name_lenght = 15,
			max_prefix_lenght = 10,
			truncate_name = true,
			tab_size = 15,
			diagnostics = "nvim_lsp",
			diagnostics_update_on_event = true,
			diagnostics_indicator = function(count)
				return "(" .. count .. ")"
			end,
			offsets = {
				{
					filetype = "neo-tree",
					text = "File Explorer",
					text_align = "left",
					separator = false,
				},
			},
			custom_filter = function(buf_number, buf_numbers)
				if vim.bo[buf_number].filetype ~= "netrw" then
					return true
				elseif vim.bo[buf_number].filetype ~= "checkhealt" then
					return true
				end
			end,
			color_icons = true,
			get_element_icon = function(element)
				local icon, hl =
					require("nvim-web-devicons").get_icon_by_filetype(element.filetype, { default = false })
				return icon, hl
			end,
			show_buffer_icons = true,
			show_buffer_close_icons = true,
			show_close_icon = true,
			show_tab_indicator = true,
			show_duplicate_prefix = true,
			duplicate_across_groups = true,
			persist_buffer_sort = true,
			separator_style = "slope",
			always_show_bufferline = true,
			auto_toggle_bufferline = true,
			hover = {
				enabled = true,
				delay = 200,
				reveal = { "close" },
			},
			sort_by = "id",
			pick = {
				alphabet = "abcdefghijklmopqrstuvwxyzABCDEFGHIJKLMOPQRSTUVWXYZ1234567890",
			},
		},
	},
}
