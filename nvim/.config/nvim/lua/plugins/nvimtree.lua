return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },

  lazy = false,

  cmd = {
    "NvimTreeToggle",
    "NvimTreeFindFile",
    "NvimTreeFindFileToggle",
  },

  keys = {
    { "<leader>f", "<cmd>NvimTreeFindFile<CR>" },
    { "<leader>t", "<cmd>NvimTreeToggle<CR>" },
  },

  init = function()
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end,

  opts = {
    sort = {
      sorter = "case_sensitive",
    },

    sync_root_with_cwd = false,

    view = {
      width = 50,
    },

    renderer = {
      group_empty = true,
    },

    filters = {
      dotfiles = false,
      git_ignored = false,
    },

    actions = {
      open_file = {
        quit_on_open = true,

        window_picker = {
          enable = false,
        },
      },

      change_dir = {
        enable = false,
      },
    },
  },
}
