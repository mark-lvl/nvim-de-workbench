return {
  'yetone/avante.nvim',
  cmd = { 'AvanteAsk', 'AvanteToggle' },
  version = false,
  opts = {
    windows = {
      position = 'right',
      width = 50,
      sidebar_header = {
        enabled = false,
      },
      ask = {
        floating = false,
        border = 'none',
      },
      edit = {
        border = 'none',
      },
    },
    hints = { enabled = false },
  },
  build = 'make',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-treesitter/nvim-treesitter',
    'saghen/blink.cmp',
  },
}
