vim.pack.add({ "https://github.com/neanias/everforest-nvim" })

vim.o.background = "dark"
require("everforest").setup({ background = "hard" })
vim.cmd.colorscheme("everforest")
