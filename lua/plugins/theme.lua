 return {
   {
     "ellisonleao/gruvbox.nvim",
     priority = 1000,
     lazy = false,
     config = function()
       require("gruvbox").setup({
         transparent_mode = true,
         overrides = {
           Normal = { bg = "none" },
           NormalNC = { bg = "none" },
           EndOfBuffer = { bg = "none" },
         },
       })
       vim.cmd.colorscheme("gruvbox")
       vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
       vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
       vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
     end,
   },
 }