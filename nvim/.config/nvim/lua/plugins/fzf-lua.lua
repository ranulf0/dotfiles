return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },

  cmd = "FzfLua",

  opts = {
    file_ignore_patterns = {
      "tags",
      "ut_assert",
      "unit_test",
      "unit-test",
      "ut-stubs",
    },

    buffers = {
      sort_lastused = true,
      show_all_buffers = false,
    },
  },

  keys = {
    { "<leader>F", function() require("fzf-lua").files() end },
    { "<leader>G", function() require("fzf-lua").live_grep() end },
    { "<leader>G", function() require("fzf-lua").grep_visual() end, mode = "v" },
    { "<leader>R", function() require("fzf-lua").oldfiles() end },
    { "<leader>B", function() require("fzf-lua").buffers() end },
    { "<leader>Q", function() require("fzf-lua").quickfix() end },
    { "<leader>C", function() require("fzf-lua").files({ cwd = vim.fn.expand("~/dotfiles"), }) end, },
  },
}
