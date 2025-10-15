vim.g.neovide_scale_factor = 1.0
local change_scale_factor = function(delta)
  vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
end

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
