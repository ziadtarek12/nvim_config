-- ~/.config/nvim/lua/plugins/copilot.lua
return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  build = ":Copilot auth",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      agent = { enabled = true },
      suggestion = { enabled = false },
      panel = { enabled = false },
    })
  end,
}
