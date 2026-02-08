return {
  "gbprod/nord.nvim",
  lazy = false,
  priority = 1000,
  config = function ()
    require("nord").setup({
      transparent = false,
      terminal_colors = true,
      diff = { mode = "bg" },
      borders = true,
    })
    vim.cmd.colorscheme("nord")
  end,
}
