local opt = vim.opt

-- Visuals & Typography
opt.termguicolors = true
opt.background = "dark"
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.colorcolumn = "100"
opt.showmode = false
opt.cmdheight = 1
opt.laststatus = 3
opt.pumheight = 12
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.fillchars = { eob = " ", fold = " ", diff = "╱" }

-- Global rounded borders for floating windows (Neovim 0.11+)
pcall(function()
  vim.o.winborder = "rounded"
end)

-- Wayland Clipboard (wl-clipboard)
opt.clipboard = "unnamedplus"

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Splits & Windows
opt.splitright = true
opt.splitbelow = true

-- Files, Undo & Performance
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = { "menu", "menuone", "noselect" }

if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font:h11.5"
  vim.g.neovide_opacity = 0.92
  vim.g.neovide_normal_opacity = 0.92
  vim.g.neovide_window_blurred = true
  vim.g.neovide_floating_shadow = true
  vim.g.neovide_cursor_vfx_mode = "railgun"
  vim.g.neovide_remember_window_size = true
end
