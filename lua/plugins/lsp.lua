return {
  -- LSP config
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      -- Enable diagnostics with proper highlighting
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      -- Add LSP capabilities
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      -- Uncomment below if using nvim-cmp
      -- capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

      -- Shared on_attach for all LSPs
      local on_attach = function(client, bufnr)
        local opts = { buffer = bufnr, noremap = true, silent = true }

        -- LSP-related keybindings
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>f", function()
          vim.lsp.buf.format({ async = true })
        end, opts)
      end

      -- Python LSP setup
      lspconfig.pyright.setup({
        on_attach = on_attach,
        capabilities = capabilities,
      })

       -- C/C++ LSP setup with clangd
       lspconfig.clangd.setup({
         cmd = { "clangd" },
         filetypes = { "c", "cpp", "objc", "objcpp" },
         root_dir = lspconfig.util.root_pattern("compile_commands.json", ".git"),
         on_attach = on_attach,
         capabilities = capabilities,
       })

       -- Go LSP setup with gopls
       lspconfig.gopls.setup({
         on_attach = on_attach,
         capabilities = capabilities,
         settings = {
           gopls = {
             analyses = {
               unusedparams = true,
             },
             staticcheck = true,
           },
         },
       })

      -- Optional: rounded borders for hover windows
      vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" })
    end,
  },

  -- Show function signature as you type
  {
    "ray-x/lsp_signature.nvim",
    config = function()
      require("lsp_signature").setup({
        bind = true,
        handler_opts = { border = "rounded" },
        hint_enable = true,
      })
    end,
  },
}
