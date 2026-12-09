return {
  "thesimonho/kanagawa-paper",
  branch = "neovim",
  lazy = false,
  priority = 1000,

  config = function()
    require("kanagawa-paper").setup({
      transparent = false,
    })

    vim.cmd.colorscheme("kanagawa-paper-ink")
  end,
}
