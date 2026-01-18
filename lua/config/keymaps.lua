-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- In your ~/.config/nvim/lua/config/init.lua or similar

-- Terminal mode mapping: Exit terminal mode with <Esc>
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {
  noremap = true,
  silent = true,
  desc = "Exit terminal mode",
})
vim.keymap.set("n", "<Tab>", vim.lsp.buf.hover, { desc = "Show function info" })

vim.keymap.set("n", "<S-Tab>", vim.diagnostic.open_float, { desc = "Show diagnostics at cursor" })

vim.keymap.set("n", "]c", "/^# %%<CR>", { desc = "Next cell" })
vim.keymap.set("n", "[c", "?^# %%<CR>", { desc = "Prev cell" })

