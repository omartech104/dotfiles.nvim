return {
  {
    "supermaven-inc/supermaven-nvim",
    config = function()
      require("supermaven-nvim").setup({
        -- Keymaps for the ghost text
        keymaps = {
          accept_suggestion = "<Tab>",
          clear_suggestion = "<C-]>",
          accept_word = "<C-j>", -- Accept just the next word
        },
        ignore_filetypes = { "context" }, -- Add any you don't want AI in
        color = {
          suggestion_color = "#808080", -- Classic gray ghost text
          cterm = 244,
        },
        log_level = "info", -- "info", "warn", "error", "debug"
        disable_inline_completion = false, -- We want this ON for ghost text
        disable_keymaps = false,
        condition = function()
          return false -- optional: return true to disable based on logic
        end,
      })
    end,
  },

  -- Adjusting your Avante config to play nice
  {
    "yetone/avante.nvim",
    opts = {
      behaviour = {
        auto_suggestions = false, -- DISABLE THIS to let Supermaven take over
      },
    },
  },
}
