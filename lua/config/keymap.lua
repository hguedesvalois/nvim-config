-- Title: My NeoVim Config
-- Author: Henrique Guedes
-- =======================
local map = vim.keymap.set
local opts = { silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Cursor settings
vim.opt.guicursor = "n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- tab creation
map("n", "<Leader>tc", ":tabnew<CR>", opts)
map("n", "<Leader>tn", ":tabnext<CR>", opts)
map("n", "<Leader>tp", ":tabprev<CR>", opts)
map("n", "<Leader>td", ":tabclose<CR>", opts)

-- Open explorer
map("n", "<Leader>e", ":Lexplore<CR>", opts)

-- Moving between buffers
map("n", "<Leader>bn", ":bn<CR>", opts)
map("n", "<Leader>bp", ":bp<CR>", opts)
map("n", "<Leader>bd", ":bd<CR>", opts)

-- Close all buffers except current
map('n', '<leader>bo', ':%bd|e#|bd#<CR>', { desc = 'Close all buffers except current' })

-- moving lines of code up and down
-- Normal mode: move current line down/up
map("n", "<C-j>", ":m .+1<CR>==", opts)
map("n", "<C-k>", ":m .-2<CR>==", opts)

-- Insert mode: move current line down/up, stay in insert mode
map("i", "<C-j>", "<Esc>:m .+1<CR>==gi", opts)
map("i", "<C-k>", "<Esc>:m .-2<CR>==gi", opts)

-- Visual mode: move selection down/up and reselect
map({ "v", "x" }, "<C-j>", ":m '>+1<CR>gv=gv", opts)
map({ "v", "x" }, "<C-k>", ":m '<-2<CR>gv=gv", opts)

-- Better indenting in visual mode
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Split and resize panes
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>se", "<C-w>=", { desc = "Equalize panes" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current pane" })

map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase width" })

-- Copy and paste to system clipboard
map({ "n", "v", "x" }, "<leader>y", '"+y')
map({ "n", "v", "x" }, "<leader>p", '"+p')

-- Write and quit
map("n", "<leader>q", ":q<CR>")
map("n", "<leader>w", ":w<CR>")

-- LSP
map("n", "<leader>lf", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer" })
