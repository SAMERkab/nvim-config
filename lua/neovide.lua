vim.o.guifont = 'FiraCode Nerd Font'
-- vim.o.guifont = 'CaskaydiaCove NFM'
-- vim.o.guifont = 'Arabic Fixed,FiraCode Nerd Font'
-- vim.o.guifont = 'Fixed'
-- vim.o.guifont = 'Simplified Arabic Fixed'
-- vim.o.guifont = 'ALM Fixed'
-- vim.o.guifont = 'Kawkab Mono'
-- vim.o.guifont = 'Cascadia Mono'

local old_font
vim.api.nvim_create_user_command('ArabicOn', function()
  vim.o.arabic = true
  old_font = vim.o.guifont
  vim.o.guifont = 'Arabic Fixed,' .. old_font
end, { nargs = 0 })

vim.api.nvim_create_user_command('ArabicOff', function()
  vim.o.arabic = false
  vim.o.guifont = old_font
end, { nargs = 0 })

-- Zoom shortcuts
vim.g.neovide_scale_factor = 1.0
local change_scale_factor = function(delta)
  vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
end

vim.keymap.set('n', '<C-0>', function()
  vim.g.neovide_scale_factor = 1.0
end)
vim.keymap.set('n', '<C-=>', function()
  change_scale_factor(1.25)
end)
vim.keymap.set('n', '<C-->', function()
  change_scale_factor(1 / 1.25)
end)
vim.keymap.set('n', '<C-kPlus>', function()
  change_scale_factor(1.25)
end)
vim.keymap.set('n', '<C-kMinus>', function()
  change_scale_factor(1 / 1.25)
end)
vim.keymap.set('n', '<C-ScrollWheelUp>', function()
  change_scale_factor(1.10)
end)
vim.keymap.set('n', '<C-ScrollWheelDown>', function()
  change_scale_factor(1 / 1.10)
end)
