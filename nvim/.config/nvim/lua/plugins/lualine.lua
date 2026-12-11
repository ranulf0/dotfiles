return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },

  event = "VeryLazy",

  opts = {
    options = {
      disabled_filetypes = {
        statusline = { "NvimTree", "alpha" },
      },

      globalstatus = false,

      section_separators = {
        left = "",
        right = "",
      },

      component_separators = "",
    },

    sections = {
      lualine_c = {
        { "filename", path = 1 },
      },
    },

    inactive_sections = {
      lualine_c = {
        { "filename", path = 1 },
      },
    },
  },
}
