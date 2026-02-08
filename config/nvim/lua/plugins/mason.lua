return {
	"mason-org/mason-lspconfig.nvim",
	dependencies = {
		{
			"folke/lazydev.nvim",
			ft = "lua",
			opts = {
				library = {
					"Lazy.nvim",
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				},
				enabled = function(root_dir)
					return not vim.uv.fs_stat(root_dir .. "/.luarc.json")
				end,
			},
		},
		{
			"mason-org/mason.nvim",
			config = function()
				require("mason").setup({
					registries = {
						"github:mason-org/mason-registry",
						"github:nvim-java/mason-registry",
						"github:Crashdummyy/mason-registry",
					},
				})
			end,
		},
		"neovim/nvim-lspconfig",
		{
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			opts = {
				ensure_installed = {
					--- FORMATTER
					"stylua",
					"gofumpt",
					"goimports",
					"golines",
					"google-java-format",
					"ktfmt",
					"csharpier",
					"clang-format",
					"shfmt",
					"fantomas",
					"yamlfix",
					"fixjson",
					--- LINT
					"golangci-lint",
					"checkstyle", -- Java
					"ktlint", -- Kotlin
					"cpplint",
					"selene",
					"stylelint",
					"jsonlint",
					"yamllint",
					--- BOTH
					"biome",
					"ruff",
				},
				start_delay = 5000,
				["mason-lspconfig"] = true,
			},
		},
	},
	opts = {
		automatic_enable = {
			exclude = {
				"rust_analyzer",
				"jdtls",
			},
		},
		ensure_installed = {
			"lua_ls", -- Lua
			"gopls", -- Go
			"rust_analyzer", -- Rust
			"zls", -- Zig
			"jdtls", -- Java
			"kotlin_language_server", -- Kotlin
			"vtsls", -- TS
			"basedpyright", -- Python
			--"roslyn", -- C#,
			"clangd", -- C/C++
			"dockerls", -- Docker
			"docker_compose_language_service", -- Docker Compose
			"bashls", -- Bash
			"html", -- html
			"htmx", -- htmx
			"cssls", -- CSS
			"tailwindcss", -- Tailwind
			"jsonls", -- JSON
			"taplo", -- TOML
			"yamlls", -- YAML/YML
			"protols", -- ProtoBuf
			"harper_ls", -- Grammar
			"typos_lsp", -- Vars Grammar
			"terraformls", -- Terraform
			"sqls", -- SQL
			"angularls", -- Angular (I Think templates)
			"astro", -- Astro
			"gradle_ls", -- Gradle
			"neocmake", -- CMake
			"autotools_ls", -- Make
			"hyprls", -- Hyprland
			"gh_actions_ls", -- Github Actions
			"marksman", -- Markdown
			"postgres_lsp", -- PostgreSQL
			"prismals", -- TS ORM Prisma
			"fsautocomplete",
		},
	},
}
