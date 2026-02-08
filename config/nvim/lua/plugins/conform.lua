return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
		default_format_opts = {
			lsp_format = "fallback",
		},
		format_after_save = {
			lsp_format = "fallback",
		},
	},
}
