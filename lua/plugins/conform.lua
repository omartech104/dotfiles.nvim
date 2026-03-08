return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters_by_ft = {
      -- Web Stack: Try biome first (it's faster), fallback to prettierd
      javascript = { "biome", "prettierd", "prettier", stop_after_first = true },
      typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
      javascriptreact = { "biome", "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "biome", "prettierd", "prettier", stop_after_first = true },

      -- Styles & Markup
      html = { "prettierd" },
      css = { "prettierd" },
      json = { "biome", "prettierd", stop_after_first = true },

      -- Python: Ruff is the king of 2026
      python = { "ruff_organize_imports", "ruff_format" },

      -- Go: Order matters here
      go = { "goimports-reviser", "gofumpt" },

      -- C++
      cpp = { "clang-format" },
    },

    -- Professional "Format on Save" logic
    format_on_save = function(bufnr)
      -- Disable autoformat for certain files (like large vendor files)
      local ignore_filetypes = { "sql" }
      if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then
        return
      end

      return {
        timeout_ms = 1000, -- Increased slightly for heavy C++ files
        lsp_fallback = true,
      }
    end,

    -- Customizing specific formatters
    formatters = {
      ["goimports-reviser"] = {
        prepend_args = { "-rm-unused" }, -- Clean up unused imports automatically
      },
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      require("mason-tool-installer").setup({
        -- Add the formatters you want here
        ensure_installed = {
          -- Web
          "prettierd",
          "biome",
          -- Python
          "ruff",
          -- Go
          "gofumpt",
          "goimports-reviser",
          -- C++
          "clang-format",
          -- Optional: Linters
          "eslint_d",
        },
        auto_update = true,
        run_on_start = true,
      })
    end,
  },
}
