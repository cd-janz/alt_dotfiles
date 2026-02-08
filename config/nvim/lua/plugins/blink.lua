return {
	"saghen/blink.cmp",
	version = "1.*",
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		cmdline = { enabled = false },
		keymap = { preset = "enter" },
		completion = {
			keyword = { range = "full" },
			trigger = { show_on_keyword = true },
			documentation = { auto_show = true, auto_show_delay_ms = 500 },
			ghost_text = { enabled = true },
			accept = { auto_brackets = { enabled = false } },
			list = { selection = { preselect = true, auto_insert = false } },
			menu = {
				auto_show = true,
				auto_show_delay_ms = 300,
				draw = {
					treesitter = { "lsp" },
					columns = {
						{ "kind_icon" },
						{ "label", gap = 1 },
					},
				},
			},
		},
		sources = {
			default = { "lazydev", "lsp", "path", "snippets", "buffer" },
			providers = {
				lazydev = {
					name = "LazyDev",
					module = "lazydev.integrations.blink",
					score_offset = 100,
				},
			},
		},
		snippets = { preset = "luasnip" },
		fuzzy = {
			implementation = "prefer_rust_with_warning",
			sorts = { "exact", "score", "label" },
		},
	},
	opts_extend = { "sources.default" },
}
