return {
  "danymat/neogen",

  opts = {},

  keys = {
    { "<leader>d", function() require("neogen").generate() end, mode = "n", },
    { "<C-j>", function() require("neogen").jump_next() end, mode = "i", },
    { "<C-k>", function() require("neogen").jump_prev() end, mode = "i", },
  },
}
