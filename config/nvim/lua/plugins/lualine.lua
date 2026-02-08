return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = {
    options = {
      theme = 'auto',
      globalstatus = true,
    },
    sections = {
      lualine_b = {'filesize', 'filetype'},
      lualine_x = {'branch', 'diff', 'diagnostics' },
      lualine_y = {'lsp_status'}
    }
  }
}
