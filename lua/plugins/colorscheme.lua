return {
  "neanias/everforest-nvim",
  priority = 1000,
  config = function()
    vim.o.background = "dark"
    require("everforest").setup({ background = "hard" })
    vim.cmd.colorscheme("everforest")
  end,
}

