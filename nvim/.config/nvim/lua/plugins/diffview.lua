return {
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    keys = {
      {
        "<leader>Gd",
        "<cmd>DiffviewOpen<cr>",
        desc = "Open Diffview",
      },
      {
        "<leader>Gc",
        "<cmd>DiffviewClose<cr>",
        desc = "Close Diffview",
      },
      {
        "<leader>Gh",
        "<cmd>DiffviewFileHistory %<cr>",
        desc = "Current File History",
      },
      {
        "<leader>GH",
        "<cmd>DiffviewFileHistory<cr>",
        desc = "Repo History",
      },
    },

    config = function()
      require("diffview").setup({
        enhanced_diff_hl = true,

        view = {
          default = {
            layout = "diff2_horizontal",
          },
        },

        file_panel = {
          win_config = {
            width = 35,
          },
        },
      })

      -- which-key group registration
      local wk = require("which-key")

      wk.add({
        { "<leader>G", group = "Git Diffview" },
      })
    end,
  },
}
