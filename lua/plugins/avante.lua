return {
  'yetone/avante.nvim',
  cmd = { 'AvanteAsk', 'AvanteToggle' },
  commit = 'ecc669a87deb2be95db49e53041c05a2d0980fd4',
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
