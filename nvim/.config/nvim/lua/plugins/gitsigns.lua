return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },

  opts = {
    preview_config = {
      border = "rounded",
    },
  },

  keys = {
    { "<leader>gs", "<cmd>Gitsigns preview_hunk<CR>" },
    { "<leader>gn", "<cmd>Gitsigns next_hunk<CR>" },
    { "<leader>gp", "<cmd>Gitsigns prev_hunk<CR>" },
    { "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>" },
    { "<leader>gb", "<cmd>Gitsigns blame<CR>" },
  },
}
