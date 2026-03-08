return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
  },
  config = function()
    local lspconfig = require("lspconfig")
    require("mason").setup()
    require("mason-lspconfig").setup({
      -- Automatically install these for you
      ensure_installed = {
        "vtsls",
        "html",
        "cssls",
        "pyright",
        "gopls",
        "clangd",
      },
    })

    -- Common capabilities (for completion, etc.)
    local capabilities = vim.lsp.protocol.make_client_capabilities()

    -- The list of servers to initialize
    local servers = { "vtsls", "html", "cssls", "pyright", "gopls", "clangd" }

    for _, lsp in ipairs(servers) do
      lspconfig[lsp].setup({
        capabilities = capabilities,
        -- You can add custom on_attach here for keymaps
      })
    end
  end,
}
