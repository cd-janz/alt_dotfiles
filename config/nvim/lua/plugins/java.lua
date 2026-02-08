return {
	"nvim-java/nvim-java",
	dependencies = {},
	config = function()
		require("java").setup({
			checks = {
				nvim_jdtls_conflict = true,
			},
			jdtls = {
				version = "1.43.0",
			},
			lombok = {
				enable = true,
			},
			java_test = {
				enable = true,
			},
			java_debug_adapter = {
				enable = true,
			},
			spring_boot_tools = {
				enable = true,
			},
			jdk = {
				auto_install = false,
			},
			log = {
				use_console = true,
				use_file = true,
				level = "info",
				log_file = vim.fn.stdpath("state") .. "/nvim-java.log",
				max_lines = 1000,
				show_location = false,
			},
		})
		vim.lsp.config("jdtls", {
			settings = {
				java = {
					configuration = {
						runtimes = {
							{ name = "JavaSE-17", path = "~/.sdkman/candidates/java/17.0.0-tem" },
							{ name = "JavaSE-21", path = "/usr/lib/jvm/java-21-openjdk", default = true },
							{ name = "JavaSE-25", path = "/usr/lib/jvm/java-25-openjdk" },
						},
					},
				},
			},
		})
		vim.lsp.enable("jdtls")
	end,
}
