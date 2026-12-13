vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

-- Autocompletion via LSP nativo (sem plugins extras)
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.opt.pumheight = 10 

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    vim.lsp.completion.enable(true, ev.data.client_id, ev.buf, {
      autotrigger = true,
    })
  end,
})

vim.lsp.enable({
  "lua_ls",
  "bashls",
  "pyright",
  "html",
  "cssls",
  "ts_ls",
  "clangd",
})
