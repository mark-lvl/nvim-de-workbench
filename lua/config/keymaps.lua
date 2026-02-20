vim.keymap.set('n', '<leader>e', '<cmd>Oil --float<CR>', { desc = 'Toggle Oil file explorer' })

vim.keymap.set('n', '<leader>a', function()
  if vim.fn.winnr('$') < 2 then
    vim.cmd('leftabove vsplit')
    vim.cmd('wincmd h')
    vim.cmd('Oil')
    vim.cmd('wincmd l')
  end

  local avante_ok = pcall(vim.cmd, 'AvanteToggle')
  if not avante_ok then
    vim.notify('Avante.nvim is not available yet (run :Lazy sync)', vim.log.levels.WARN)
  end
end, { desc = 'Open AI agent sidebar (3-column)' })

vim.keymap.set('n', '<leader>db', function()
  vim.cmd('DBUIToggle')
end, { desc = 'Open SQL/database dashboard' })

vim.keymap.set('n', 'gl', function()
  vim.diagnostic.open_float(nil, { border = 'none', scope = 'line' })
end, { desc = 'Open diagnostics float' })

vim.keymap.set('n', '<leader>cf', function()
  require('conform').format({ lsp_format = 'fallback' })
end, { desc = 'Format current file' })

for _, key in ipairs({ 'h', 'j', 'k', 'l' }) do
  vim.keymap.set('n', '<A-' .. key .. '>', '<C-w>' .. key, { desc = 'Move to split ' .. key })
  vim.keymap.set('t', '<A-' .. key .. '>', '<C-\\><C-n><C-w>' .. key, { desc = 'Move to split ' .. key })
end
