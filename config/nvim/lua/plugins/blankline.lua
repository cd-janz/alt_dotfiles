return {
	"lukas-reineke/indent-blankline.nvim",
	event = "BufEnter",
	dependencies = { "HiPhish/rainbow-delimiters.nvim" },
	main = "ibl",
	---@module "ibl"
	---@type ibl.config
	opts = {},
	config = function()
		local highlight = {
			"RainbowWhite",
			"RainbowRed",
			"RainbowYellow",
			"RainbowBlue",
			"RainbowOrange",
			"RainbowGreen",
			"RainbowViolet",
			"RainbowCyan",
		}
		local hooks = require("ibl.hooks")
		hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
			vim.api.nvim_set_hl(0, "RainbowWhite", { fg = "#F0F8FF" })
			vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#FFADAD" })
			vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#FDFFB6" })
			vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#A0C4FF" })
			vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#FFD6A5" })
			vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#CAFFBF" })
			vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#BDB2FF" })
			vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#9BF6FF" })
		end)
		vim.g.rainbow_delimiters = { highlight = highlight }
		require("ibl").setup({
			scope = { enabled = true, highlight = highlight },
			exclude = {
				buftypes = { "nofile" },
				filetypes = { "dashboard" },
			},
		})
		hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
	end,
}
