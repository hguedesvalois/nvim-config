local map = vim.keymap.set
local opts = { silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- tab creation
map("n", "<Leader>tc", ":tabnew<CR>", opts)
map("n", "<Leader>tn", ":tabnext<CR>", opts)
map("n", "<Leader>tp", ":tabprev<CR>", opts)
map("n", "<Leader>td", ":tabclose<CR>", opts)

-- open
map("n", "<Leader>e", ":Lexplore<CR>", opts)
map("n", "<Leader>f", ":find", opts)

-- buffer
map("n", "<Leader>bn", ":bn<CR>", opts)
map("n", "<Leader>bp", ":bp<CR>", opts)


-- moving lines of code up and down
-- Normal mode: move current line down/up
map("n", "<C-j>", ":m .+1<CR>==", opts)
map("n", "<C-k>", ":m .-2<CR>==", opts)

-- Insert mode: move current line down/up, stay in insert mode
map("i", "<C-j>", "<Esc>:m .+1<CR>==gi", opts)
map("i", "<C-k>", "<Esc>:m .-2<CR>==gi", opts)

-- Visual mode: move selection down/up and reselect
map("v", "<C-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<C-k>", ":m '<-2<CR>gv=gv", opts)

-- Split and resize panes
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>se", "<C-w>=", { desc = "Equalize panes" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current pane" })

map("n", "<C-Up>",    "<cmd>resize +2<CR>",          { desc = "Increase height" })
map("n", "<C-Down>",  "<cmd>resize -2<CR>",          { desc = "Decrease height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase width" })
