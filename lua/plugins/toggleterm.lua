return {
  'akinsho/toggleterm.nvim',
  version = '*',
  opts = {
    direction = 'float',
    float_opts = {
      border = 'none',
      winblend = 10,
    },
    shade_terminals = true,
    start_in_insert = true,
    persist_size = true,
  },
  config = function(_, opts)
    require('toggleterm').setup(opts)

    local Terminal = require('toggleterm.terminal').Terminal
    local data_terminal = Terminal:new({
      hidden = true,
      direction = 'float',
      close_on_exit = false,
    })

    vim.api.nvim_create_user_command('DataRun', function(command)
      local cmd = table.concat(command.fargs, ' ')
      if cmd == '' then
        vim.notify('Usage: :DataRun <command>', vim.log.levels.WARN)
        return
      end

      data_terminal:toggle()
      data_terminal:send(cmd .. '\n', false)
    end, {
      nargs = '+',
      complete = 'shellcmd',
      desc = 'Run data-heavy command asynchronously in a terminal',
    })

    vim.keymap.set('n', '<leader>tt', '<cmd>ToggleTerm<CR>', { desc = 'Toggle async terminal' })
    vim.keymap.set('n', '<leader>dr', '<cmd>DataRun ', { desc = 'Run async data command' })
  end,
}
