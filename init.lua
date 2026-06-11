-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require 'config.options'
require 'config.keymaps'
require 'config.autocommands'
require 'config.user-commands'
require 'config.packages'
require 'config.lazy'

if vim.g.neovide then
  require 'config.neovide'
elseif vim.g.vscode then
  -- ...
end
