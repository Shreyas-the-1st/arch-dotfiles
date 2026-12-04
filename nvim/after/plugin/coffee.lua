local function apply_coffee()
  local set = vim.api.nvim_set_hl
  local bg     = "#16110E"
  local bg_alt = "#231A16"
  local border = "#4E3B32"
  local muted  = "#856854"
  local accent = "#9C7A63"
  local warm   = "#B3927B"
  local sage   = "#949C70"
  local clay   = "#B36F60"
  local fg     = "#E6D8CC"

  local groups = {
    Normal                  = { fg = fg, bg = bg },
    NormalNC                = { fg = fg, bg = bg },
    NormalFloat             = { fg = fg, bg = bg_alt },
    FloatBorder             = { fg = accent, bg = bg_alt },
    FloatTitle              = { fg = bg, bg = accent, bold = true },
    WinSeparator            = { fg = border, bg = bg },
    VertSplit               = { fg = border, bg = bg },
    CursorLine              = { bg = bg_alt },
    CursorLineNr            = { fg = accent, bold = true },
    LineNr                  = { fg = muted },
    Visual                  = { bg = border },
    Search                  = { fg = bg, bg = warm },
    IncSearch               = { fg = bg, bg = accent, bold = true },
    Pmenu                   = { fg = fg, bg = bg_alt },
    PmenuSel                = { fg = bg, bg = accent, bold = true },
    StatusLine              = { fg = fg, bg = bg_alt },
    StatusLineNC            = { fg = muted, bg = bg },
    TabLine                 = { fg = muted, bg = bg_alt },
    TabLineSel              = { fg = bg, bg = accent, bold = true },
    Directory               = { fg = accent, bold = true },
    Title                   = { fg = accent, bold = true },
    Question                = { fg = warm },
    MoreMsg                 = { fg = sage },
    WarningMsg              = { fg = warm },
    ErrorMsg                = { fg = clay, bold = true },
    MatchParen              = { fg = bg, bg = accent, bold = true },

    Comment                 = { fg = muted, italic = true },
    Constant                = { fg = warm },
    String                  = { fg = sage },
    Character               = { fg = sage },
    Number                  = { fg = warm },
    Boolean                 = { fg = clay },
    Identifier              = { fg = fg },
    Function                = { fg = accent, bold = true },
    Statement               = { fg = clay },
    Conditional             = { fg = clay },
    Repeat                  = { fg = clay },
    Operator                = { fg = warm },
    Keyword                 = { fg = clay },
    PreProc                 = { fg = accent },
    Include                 = { fg = clay },
    Type                    = { fg = warm },
    StorageClass            = { fg = warm },
    Structure               = { fg = warm },
    Special                 = { fg = accent },
    Delimiter               = { fg = warm },

    ["@variable"]           = { fg = fg },
    ["@variable.builtin"]   = { fg = clay },
    ["@variable.parameter"] = { fg = warm },
    ["@variable.member"]    = { fg = fg },
    ["@property"]           = { fg = fg },
    ["@field"]              = { fg = fg },
    ["@function"]           = { fg = accent, bold = true },
    ["@function.builtin"]   = { fg = accent },
    ["@function.call"]      = { fg = accent },
    ["@function.method"]    = { fg = accent },
    ["@method"]             = { fg = accent },
    ["@constructor"]        = { fg = warm },
    ["@keyword"]            = { fg = clay },
    ["@keyword.function"]   = { fg = clay },
    ["@keyword.return"]     = { fg = clay },
    ["@keyword.operator"]   = { fg = warm },
    ["@type"]               = { fg = warm },
    ["@type.builtin"]       = { fg = warm },
    ["@module"]             = { fg = warm },
    ["@namespace"]          = { fg = warm },
    ["@constant"]           = { fg = warm },
    ["@constant.builtin"]   = { fg = clay },
    ["@string"]             = { fg = sage },
    ["@punctuation"]        = { fg = muted },
    ["@tag"]                = { fg = clay },
    ["@tag.attribute"]      = { fg = warm },
    ["@lsp.type.function"]  = { fg = accent },
    ["@lsp.type.method"]    = { fg = accent },
    ["@lsp.type.type"]      = { fg = warm },
    ["@lsp.type.class"]     = { fg = warm },
    ["@lsp.type.struct"]    = { fg = warm },
    ["@lsp.type.interface"] = { fg = warm },
    ["@lsp.type.namespace"] = { fg = warm },
    ["@lsp.type.variable"]  = { fg = fg },
    ["@lsp.type.property"]  = { fg = fg },

    DiagnosticError         = { fg = clay },
    DiagnosticWarn          = { fg = warm },
    DiagnosticInfo          = { fg = accent },
    DiagnosticHint          = { fg = sage },

    NeoTreeNormal           = { fg = fg, bg = bg },
    NeoTreeNormalNC         = { fg = fg, bg = bg },
    NeoTreeDirectoryIcon    = { fg = accent },
    NeoTreeDirectoryName    = { fg = warm },
    NeoTreeRootName         = { fg = accent, bold = true },
    TelescopeBorder         = { fg = accent, bg = bg },
    TelescopePromptBorder   = { fg = accent, bg = bg_alt },
    TelescopeSelection      = { fg = bg, bg = accent, bold = true },
    SnacksDashboardHeader   = { fg = accent },
    SnacksDashboardIcon     = { fg = accent },
    SnacksDashboardKey      = { fg = warm },
    SnacksDashboardDesc     = { fg = fg },
    SnacksPickerBorder      = { fg = accent, bg = bg },
    DashboardHeader         = { fg = accent },
    AlphaHeader             = { fg = accent },
    WhichKey                = { fg = accent },
    WhichKeyGroup           = { fg = warm },
    WhichKeyDesc            = { fg = fg },
    LazyH1                  = { fg = bg, bg = accent, bold = true },
    LazyButtonActive        = { fg = bg, bg = accent, bold = true },
    NoiceCmdlinePopupBorder = { fg = accent },
    NoiceCmdlineIcon        = { fg = accent },
  }

  for group, opts in pairs(groups) do
    set(0, group, opts)
  end
end

apply_coffee()
vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme", "BufEnter" }, {
  callback = apply_coffee,
})
vim.api.nvim_create_autocmd("User", {
  pattern = "LazyDone",
  callback = apply_coffee,
})

if vim.g.neovide then
  vim.g.neovide_title_background_color = "#16110E"
  vim.g.neovide_title_text_color = "#E6D8CC"
end
