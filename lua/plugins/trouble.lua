return {
  'folke/trouble.nvim',
  cmd = { 'Trouble' },
  opts = {
    focus = true,
    win = { border = 'none' },
  },
  keys = {
    {
      '<leader>xx',
      '<cmd>Trouble diagnostics toggle focus=true<CR>',
      desc = 'Diagnostics (Trouble)',
    },
    {
      '<leader>xq',
      '<cmd>Trouble qflist toggle<CR>',
      desc = 'Quickfix (Trouble)',
    },
  },
}
