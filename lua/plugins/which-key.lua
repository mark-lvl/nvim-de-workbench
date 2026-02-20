return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    delay = 0,
    preset = 'modern',
    spec = {
      { '<leader>a', desc = 'AI Agent' },
      { '<leader>d', desc = 'Data' },
      { '<leader>db', desc = 'Database Dashboard' },
      { '<leader>e', desc = 'Explorer' },
      { '<leader>t', desc = 'Terminal' },
    },
  },
  keys = {
    {
      '<leader>?',
      function()
        require('which-key').show({ global = false })
      end,
      desc = 'Buffer local keymaps',
    },
  },
}
