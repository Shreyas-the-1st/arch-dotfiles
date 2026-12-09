return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format buffer or selection",
      },
    },
    opts = {
      formatters_by_ft = {
        rust = { "rustfmt" },
        python = { "ruff_fix", "ruff_format" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        lua = { "stylua" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        sh = { "shfmt" },
        bash = { "shfmt" },
        zsh = { "shfmt" },
        toml = { "taplo" },
        sql = { "sql_formatter" },
        r = { "r_styler" },
      },
      formatters = {
        r_styler = {
          command = "Rscript",
          args = {
            "-e",
            "con <- file('stdin'); lines <- readLines(con, warn=FALSE); close(con); if (requireNamespace('styler', quietly=TRUE)) cat(styler::style_text(lines), sep='\n') else cat(lines, sep='\n')",
          },
          stdin = true,
        },
      },
      format_on_save = function(bufnr)
        local skip = { fasta = true, fastq = true, bed = true, gff = true, sam = true, vcf = true }
        if skip[vim.bo[bufnr].filetype] then
          return nil
        end
        return { timeout_ms = 1500, lsp_format = "fallback" }
      end,
    },
  },

  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        sh = { "shellcheck" },
        bash = { "shellcheck" },
      }

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("NvimLintAutocmd", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
