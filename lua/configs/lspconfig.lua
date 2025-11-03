require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "tailwindcss", "ts_ls", "vue_ls" }

vim.lsp.config("ts_ls", {
  init_options = {
    plugins = {
      {
        name = "@vue/typescript-plugin",
        location = vim.fn.stdpath "data" .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
        languages = { "vue" },
        configNamespace = "typescript",
      },
    },
  },
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
