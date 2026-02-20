return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    delay = 0,
    preset = 'modern',
    spec = {
      { '<leader>a', desc = 'AI Agent' },
      { '<leader>c', desc = 'Code' },
      { '<leader>d', desc = 'Data' },
      { '<leader>db', desc = 'Database Dashboard' },
      { '<leader>e', desc = 'Explorer' },
      { '<leader>t', desc = 'Terminal' },
      { '<leader>x', desc = 'Diagnostics Panel' },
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
