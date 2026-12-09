return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local parsers = {
        "rust",
        "python",
        "c",
        "cpp",
        "r",
        "rnoweb",
        "lua",
        "luadoc",
        "vim",
        "vimdoc",
        "query",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
        "bash",
        "toml",
        "xml",
        "sql",
        "latex",
        "bibtex",
        "dockerfile",
        "git_config",
        "git_rebase",
        "gitcommit",
        "gitignore",
        "diff",
        "regex",
      }

      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup({
          ensure_installed = parsers,
          auto_install = false,
          highlight = { enable = true },
          indent = { enable = true },
        })
      else
        require("nvim-treesitter").install(parsers)
        vim.api.nvim_create_autocmd("FileType", {
          callback = function()
            pcall(vim.treesitter.start)
          end,
        })
      end
    end,
  },
}
