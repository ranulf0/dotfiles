return {
  {
    "github/copilot.vim",
  },

  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      "github/copilot.vim",
      "nvim-lua/plenary.nvim",
    },

    opts = {
      window = {
        layout = "float",
        border = "rounded",
        title_pos = "center",
      },

      headers = {
        user = "<",
        assistant = ">",
      },

      auto_close = true,
      auto_insert_mode = true,
    },

    keys = {
      { "<leader>cc", "<cmd>CopilotChat<CR>", mode = { "n", "v" } },
      { "<leader>ce", "<cmd>CopilotChatExplain<CR>", mode = { "n", "v" } },
      { "<leader>cf", "<cmd>CopilotChatFix<CR>", mode = { "n", "v" } },
      { "<leader>ct", "<cmd>CopilotChatTests<CR>", mode = { "n", "v" } },
      { "<leader>co", "<cmd>CopilotChatOptimize<CR>", mode = { "n", "v" } },
    },
  },
}
