-- ~/.config/nvim/lua/plugins/copilotchat.lua
return {
  "CopilotC-Nvim/CopilotChat.nvim",
  cmd = "CopilotChat",
  keys = {
    { "<leader>cc", "<cmd>CopilotChat<cr>", desc = "Copilot Chat" },
    { "<leader>ce", ":CopilotChatExplain<cr>", desc = "Explain Code" },
  },
  dependencies = {
    "zbirenbaum/copilot.lua",
    "nvim-lua/plenary.nvim",
  },
  opts = {
    debug = false,
    show_help = true,
  },
}
