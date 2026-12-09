return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      term_colors = true,
      color_overrides = {
        mocha = {
          base = "#121218",      -- Deep charcoal canvas
          mantle = "#0d0d12",    -- Darker sidebar/statusline
          crust = "#09090d",     -- Deepest frame
          mauve = "#a855f7",     -- Deep vibrant purple accent
          lavender = "#c084fc",  -- Soft purple secondary
          blue = "#00d4ff",      -- Neon blue primary highlight
          sapphire = "#38bdf8",  -- Electric sky highlight
          sky = "#7dd3fc",
        },
      },
      custom_highlights = function(colors)
        return {
          FloatBorder = { fg = colors.mauve, bg = colors.mantle },
          NormalFloat = { bg = colors.mantle },
          TelescopeBorder = { fg = colors.mauve, bg = colors.mantle },
          TelescopePromptBorder = { fg = colors.blue, bg = colors.mantle },
          TelescopePromptTitle = { fg = colors.crust, bg = colors.blue, bold = true },
          TelescopePreviewTitle = { fg = colors.crust, bg = colors.mauve, bold = true },
          TelescopeResultsTitle = { fg = colors.crust, bg = colors.lavender, bold = true },
          CursorLineNr = { fg = colors.blue, bold = true },
          Search = { fg = colors.crust, bg = colors.blue, bold = true },
          IncSearch = { fg = colors.crust, bg = colors.mauve, bold = true },
          WinSeparator = { fg = "#2a273f" },
          NeoTreeDirectoryIcon = { fg = colors.mauve },
          NeoTreeDirectoryName = { fg = colors.lavender },
          NeoTreeRootName = { fg = colors.blue, bold = true },
        }
      end,
      integrations = {
        blink_cmp = true,
        gitsigns = true,
        lsp_trouble = true,
        mason = true,
        neotree = true,
        snacks = true,
        telescope = { enabled = true },
        treesitter = true,
        which_key = true,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
