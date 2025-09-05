local M = {}

M.defaults = {
  resize = {
    ignored_events = {
      'BufEnter',
      'WinEnter',
    },
    ignored_filetypes = { 'NvimTree' },
    default_amount = 3,
  },
  move = {
    wrap_at_edge = false,
  },
}

M.options = {}

function M.setup(opts)
  M.options = vim.tbl_deep_extend('force', M.defaults, opts or {})
end

return M