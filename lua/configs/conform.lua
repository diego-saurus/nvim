local prettier = { "prettier" }

local options = {
  formatters = {
    dart_format = {
      command = "dart",
      args = { "format", "$FILENAME" },
    },
  },

  formatters_by_ft = {
    lua = { "stylua" },
    dart = { "dart_format" },
    astro = prettier,
    json = prettier,
    javascript = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    javascriptreact = prettier,
    scss = prettier,
    css = prettier,
    html = prettier,
    vue = prettier,
    yaml = prettier,
  },
  format_on_save = {
    timeout_ms = 5000,
    lsp_fallback = true,
  },
}

return options
