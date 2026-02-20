return {
  'stevearc/dressing.nvim',
  opts = {
    input = {
      border = 'none',
      win_options = {
        winblend = 10,
      },
    },
    select = {
      backend = { 'builtin', 'nui' },
      builtin = {
        border = 'none',
      },
      nui = {
        border = {
          style = 'none',
        },
      },
    },
  },
}
