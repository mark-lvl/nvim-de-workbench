return {
  'stevearc/overseer.nvim',
  cmd = { 'OverseerRun', 'OverseerRunCmd', 'OverseerToggle', 'OverseerQuickAction' },
  keys = {
    { '<leader>dr', '<cmd>OverseerRunCmd<CR>', desc = 'Run async data command' },
    { '<leader>tt', '<cmd>OverseerToggle<CR>', desc = 'Toggle task list' },
  },
  opts = {
    strategy = {
      'terminal',
      direction = 'horizontal',
      open_on_start = true,
      quit_on_exit = 'never',
    },
    task_list = {
      direction = 'right',
      min_width = 45,
      default_detail = 1,
      bindings = {
        ['q'] = function()
          vim.cmd('OverseerToggle')
        end,
      },
    },
    form = {
      border = 'none',
      win_opts = { winblend = 10 },
    },
    confirm = {
      border = 'none',
      win_opts = { winblend = 10 },
    },
  },
  config = function(_, opts)
    require('overseer').setup(opts)
    vim.api.nvim_create_user_command('DataRun', function(command)
      local cmd = table.concat(command.fargs, ' ')
      if cmd == '' then
        vim.notify('Usage: :DataRun <command>', vim.log.levels.WARN)
        return
      end
      vim.cmd({ cmd = 'OverseerRunCmd', args = { cmd } })
    end, {
      nargs = '+',
      complete = 'shellcmd',
      desc = 'Run data-heavy command asynchronously',
    })
  end,
}
