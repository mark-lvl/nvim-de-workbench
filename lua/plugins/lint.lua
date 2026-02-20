return {
  'mfussenegger/nvim-lint',
  event = { 'BufReadPost', 'BufNewFile' },
  config = function()
    local lint = require('lint')
    lint.linters_by_ft = {
      python = { 'ruff' },
      sql = { 'sqlfluff' },
      yaml = { 'yamllint' },
      markdown = { 'markdownlint' },
    }

    local lint_augroup = vim.api.nvim_create_augroup('data-architect-lint', { clear = true })
    vim.api.nvim_create_autocmd({ 'BufWritePost', 'InsertLeave' }, {
      group = lint_augroup,
      callback = function()
        lint.try_lint()
      end,
    })

    vim.keymap.set('n', '<leader>cl', function()
      lint.try_lint()
    end, { desc = 'Run lint for current buffer' })
  end,
}
