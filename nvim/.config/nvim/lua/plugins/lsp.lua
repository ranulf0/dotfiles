return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },

  keys = {
    { "gK", vim.lsp.buf.hover, desc = "LSP Hover" },
    { "gd", vim.lsp.buf.definition, desc = "Go to Definition" },
  },

  config = function()
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = {
            globals = { "vim" },
          },
        },
      },
    })

    vim.lsp.enable({
      "lua_ls",
      "pyright",
      "bashls",
      "rust_analyzer",
    })

    vim.diagnostic.config({
      virtual_text = true,
    })
  end,
}
