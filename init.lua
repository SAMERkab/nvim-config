-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require 'options'
require 'keymaps'
require 'autocommands'
require 'user-commands'

-- For example, to add the "nohlsearch" package to automatically turn off search highlighting after
-- 'updatetime' and when going to insert mode
vim.cmd 'packadd! nohlsearch'

if vim.g.neovide then
  require 'neovide'
elseif vim.g.vscode then
  vim.o.showmode = false
end

require 'setup-plugin-building'
require 'plugins'
