local o = vim.opt

o.termguicolors = true
vim.loader.enable()
o.number = true
o.relativenumber = true
o.clipboard = "unnamedplus"
o.syntax = "on"
o.autoindent = true
o.cursorline = true
o.expandtab = true
o.encoding = "UTF-8"
o.wrap = true
o.linebreak = true
o.textwidth = 80
o.formatoptions:append({ "t", "c" })
vim.o.mousemoveevent = true
