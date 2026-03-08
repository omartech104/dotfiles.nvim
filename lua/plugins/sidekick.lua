return {
  "folke/sidekick.nvim",
  dependencies = { "folke/snacks.nvim" },
  keys = {
    {
      "<leader>as",
      function()
        -- Using the Lua API directly is safer for passing arguments
        require("sidekick.cli").toggle({ name = "groq", focus = true })
      end,
      desc = "Groq Side Panel",
    },
  },
  opts = {
    cli = {
      win = {
        layout = "right",
        width = 45,
      },
      tools = {
        ["groq"] = {
          -- MUST be a table: { "executable", "arg1", "arg2" }
          -- This is what stops the E1174 error
          cmd = { "sh", "-c", "groq" },
          env = {
            GROQ_API_KEY = os.getenv("GROQ_API_KEY"),
          },
        },
      },
    },
    nes = { enabled = false },
  },
}
