return {
  {
    "numToStr/Comment.nvim",
    keys = {
      { "gcc", mode = "n", desc = "Comment line" },
      { "gc", mode = { "n", "v" }, desc = "Comment selection" },
      { "<leader>/", "gcc", remap = true, desc = "Toggle comment line" },
      { "<leader>/", "gc", mode = "v", remap = true, desc = "Toggle comment selection" },
    },
    opts = {},
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<C-\\>", "<cmd>ToggleTerm direction=float<CR>", mode = { "n", "t" }, desc = "Toggle floating terminal" },
      { "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", desc = "Floating terminal" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal size=14<CR>", desc = "Horizontal terminal" },
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=65<CR>", desc = "Vertical terminal" },
    },
    opts = {
      open_mapping = [[<C-\>]],
      autochdir = true,
      shade_terminals = false,
      direction = "float",
      float_opts = {
        border = "rounded",
      },
    },
  },
}
