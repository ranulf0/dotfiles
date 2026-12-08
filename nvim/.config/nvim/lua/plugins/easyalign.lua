return {
  "junegunn/vim-easyalign",
  keys = {
    { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }},
    { "gl", "<Plug>(LiveEasyAlign)", mode = { "n", "x" }},
    { "<leader>\\", ":'<,'>EasyAlign */\\\\$/<CR>", mode = "x" },
  },
  url = "git@github.com:junegunn/vim-easy-align.git"
}
