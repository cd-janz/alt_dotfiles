return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"BurntSushi/ripgrep",
		"sharkdp/fd",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install",
		},
		{ "nvim-tree/nvim-web-devicons", opts = {} },
	},
	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")
		local actions = require("telescope.actions")
		local open_with_trouble = require("trouble.sources.telescope")
		telescope.setup({
			defaults = {
				mappings = {
					n = { ["<c-t>"] = open_with_trouble },
				},
			},
			extensions = {
				fzf_native = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
			},
		})
		telescope.load_extension("fzf")
		vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
		vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
		vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
		vim.keymap.set("n", "<leader>ft", ":TodoTelescope<CR>", { desc = "Telescope TODO" })
		vim.keymap.set("n", "<leader>fq", builtin.quickfix, { desc = "Telescope Quickfix" })
	end,
}
