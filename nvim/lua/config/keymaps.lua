local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Going to explorer
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

-- Moving selected lines one position below
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")

-- Moving selected lines one postion udp
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Copy selection text like regular Ctrl + c 
vim.keymap.set("v", "<C-c>", '"+y', { desc = "Copy selection to system clipboard" })

-- Telescope keymaps
vim.keymap.set('n', '<leader>ff', '<cmd>Telescope find_files<CR>', opts)
vim.keymap.set('n', '<leader>fg', '<cmd>Telescope live_grep<CR>', opts)
vim.keymap.set('n', '<leader>fb', '<cmd>Telescope buffers<CR>', opts)
vim.keymap.set('n', '<leader>fh', '<cmd>Telescope help_tags<CR>', opts)

-- NeoTree
vim.keymap.set("n", "<leader>x", "<cmd>silent! :Neotree left toggle<CR>", { desc = "NeoTree" }, opts)

vim.keymap.set("n", "<leader>tc", ":ColorschemePicker<CR>", { desc = "Theme Chooser" })

