return {
  'catppuccin/nvim',
  name = 'catppuccin',
  priority = 1000,
  opts = {
    flavour = 'mocha',
    transparent_background = true,
    dim_inactive = {
      enabled = true,
      shade = 'dark',
      percentage = 0.25,
    },
    integrations = {
      blink_cmp = true,
      fzf = true,
      mason = true,
      native_lsp = {
        enabled = true,
      },
      treesitter = true,
      which_key = true,
    },
  },
  config = function(_, opts)
    require('catppuccin').setup(opts)
    vim.cmd.colorscheme('catppuccin-mocha')
  end,
}
