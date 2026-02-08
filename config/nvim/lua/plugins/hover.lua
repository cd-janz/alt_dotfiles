return {
	"lewis6991/hover.nvim",
	opts = {
		providers = {
			"hover.providers.diagnostic",
			"hover.providers.lsp",
			"hover.providers.dap",
			"hover.providers.man",
			"hover.providers.dictionary",
		},
		preview_opts = { border = "single" },
		title = true,
		mouse_providers = { "hover.providers.lsp" },
		mouse_delay = 1000,
	},
}
