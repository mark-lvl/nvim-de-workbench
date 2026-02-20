vim.keymap.set('n', '<leader>e', '<cmd>Oil --float<CR>', { desc = 'Toggle Oil file explorer' })

local function ensure_oil_sidebar()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == 'oil' then
      return win
    end
  end

  vim.cmd('leftabove vsplit')
  local oil_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(oil_win, math.max(30, math.floor(vim.o.columns * 0.2)))
  vim.cmd('Oil')
  return oil_win
end

vim.keymap.set('n', '<leader>a', function()
  local current_win = vim.api.nvim_get_current_win()
  local oil_win = ensure_oil_sidebar()
  if oil_win == current_win then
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
