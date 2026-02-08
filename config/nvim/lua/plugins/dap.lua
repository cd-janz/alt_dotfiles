return {
	"mfussenegger/nvim-dap",
	dependencies = {
		{
			"theHamsta/nvim-dap-virtual-text",
			opts = {
				enabled = true,
				enabled_commands = true,
				highlight_changed_variables = true,
				highlight_new_as_changed = false,
				show_stop_reason = true,
				commented = true,
				only_first_definition = true,
				all_references = false,
				clear_on_continue = false,
				display_callback = function(variable, _, _, _, _)
					return " = " .. variable.value:gsub("%s+", " ")
				end,
				virt_text_pos = "inline",
				all_frames = false,
				virt_lines = false,
				virt_text_win_col = nil,
			},
		},
		{
			"jay-babu/mason-nvim-dap.nvim",
			opts = {
				ensure_installed = {
					"codelldb",
					"delve",
					"java-debug-adapter",
					"kotlin-debug-adapter",
					"firefox-debug-adapter",
					"debugpy",
					"netcoredbg",
					"bash-debug-adapter",
				},
				automatic_installation = true,
			}
		},
	}
}
