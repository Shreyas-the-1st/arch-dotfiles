local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight yanked text briefly
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 180 })
  end,
})

-- Resize splits evenly when Kitty window is resized
autocmd("VimResized", {
  group = augroup("ResizeSplits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- 4-space indentation for Rust, C/C++, and R
autocmd("FileType", {
  group = augroup("LangIndent", { clear = true }),
  pattern = { "rust", "c", "cpp", "r", "python" },
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- Preserve real tabs in tab-delimited bioinformatics & Makefile formats
autocmd("FileType", {
  group = augroup("BioTabs", { clear = true }),
  pattern = { "bed", "gff", "sam", "vcf", "tsv", "make" },
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
  end,
})

-- Wrap & spellcheck for Markdown and LaTeX scientific writing
autocmd("FileType", {
  group = augroup("ProseWriting", { clear = true }),
  pattern = { "markdown", "tex", "plaintex" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { "en_us" }
  end,
})
