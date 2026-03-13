vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Bootstrap Lazy Package Manager 
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load Plugins
require("lazy").setup( { spec = "plugins" }, { change_detection = { notify = false }, } )

-- Load Configuration
require("config.keymaps")
require("config.options")

-- Load Default Colorscheme
vim.cmd.colorscheme("gruvbox-material")

-- Load Default colorized
-- vim.cmd.colorscheme("gruvbox-material")
-- vim.cmd.colorscheme("rose-pine")
-- vim.cmd.colorscheme("tokyonight")
-- vim.cmd.colorscheme("catppuccin-latte")
-- vim.cmd.colorscheme("gruvbox")
-- vim.cmd.colorscheme("onedark")
