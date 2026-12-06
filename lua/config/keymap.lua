vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- tab creation
vim.keymap.set("n", "<Leader>tc", ":tabnew<CR>")
vim.keymap.set("n", "<Leader>tn", ":tabnext<CR>")
vim.keymap.set("n", "<Leader>tp", ":tabprev<CR>")
vim.keymap.set("n", "<Leader>td", ":tabclose<CR>")

vim.keymap.set("n", "<Leader>e", ":Lexplore<CR>")
vim.keymap.set("n", "<Leader>f", ":find<CR>")
