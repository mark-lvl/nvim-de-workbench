return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      lua = { 'stylua' },
      python = { 'isort', 'black' },
      rust = { 'rustfmt' },
      sql = { 'sqlfluff' },
      yaml = { 'prettier' },
      json = { 'prettier' },
      markdown = { 'prettier' },
      javascript = { 'prettierd', 'prettier', stop_after_first = true },
      typescript = { 'prettierd', 'prettier', stop_after_first = true },
    },
    format_on_save = {
      timeout_ms = 400,
      lsp_format = 'fallback',
    },
  },
}
