-- [[ Basic Autocommands ]].
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  callback = function()
    vim.hl.on_yank()
  end,
})

local function clear_cmdarea()
  vim.defer_fn(function()
    vim.api.nvim_echo({}, false, {})
  end, 800)
end

vim.api.nvim_create_user_command('AutosaveOn', function()
  vim.api.nvim_create_autocmd({ 'InsertLeave', 'TextChanged' }, {
    desc = 'Autosave',
    group = vim.api.nvim_create_augroup('AUTOSAVE', { clear = true }),
    callback = function()
      if #vim.api.nvim_buf_get_name(0) ~= 0 and vim.bo.buflisted then
        vim.cmd 'silent w'

        local time = vim.fn.strftime '%H:%M:%S'
        -- print nice colored msg
        vim.api.nvim_echo({ { '󰄳', 'LazyProgressDone' }, { ' file autosaved at ' .. time } }, false, {})
        clear_cmdarea()
      end
    end,
  })
end, { nargs = 0 })

vim.api.nvim_create_user_command('AutosaveOff', function()
  vim.api.nvim_clear_autocmds { group = 'AUTOSAVE' }
end, { nargs = 0 })


-- vim.api.nvim_create_autocmd({ 'BufWinLeave' }, {
--   pattern = { '*.*' },
--   desc = 'save view (folds), when closing file',
--   command = 'mkview',
-- })
-- vim.api.nvim_create_autocmd({ 'BufWinEnter' }, {
--   pattern = { '*.*' },
--   desc = 'load view (folds), when opening file',
--   command = 'silent! loadview',
-- })

-- vim.api.nvim_create_autocmd("TermOpen", {
--   group = vim.api.nvim_create_augroup("custom-term-open", { clear = true }),
--   callback = function()
--     vim.opt.number = false
--     vim.opt.relativenumber = false
--   end,
-- })
