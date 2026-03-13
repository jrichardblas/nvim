local opt = vim.opt

--Identation
opt.wrap = false

--Appearance
opt.number = true
opt.relativenumber = true
opt.termguicolors = true

vim.opt.fillchars = { eob = " " }

--Desactivate Vertical Lines
opt.fillchars:append {
  vert = " "
  --vertleft = " ",
  --vertright = " ",
  --verthoriz = " ",
  --horiz = " ",
  --horizup = " ",
  --horizdown = " ",
  --horizleft = " ",
  --horizright = " ",
  --cross = " "
}

--Identation tabs
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true


opt.numberwidth = 6

-- Panel Status NeoTree
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })


