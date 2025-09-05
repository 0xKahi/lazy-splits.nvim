local M = {}

function M.is_full_height(winnr)
  local window_height = vim.o.lines - vim.o.cmdheight
  if (vim.o.laststatus == 1 and #vim.api.nvim_tabpage_list_wins(0) > 1) or vim.o.laststatus > 1 then
    window_height = window_height - 1
  end
  if (vim.o.showtabline == 1 and #vim.api.nvim_list_tabpages() > 1) or vim.o.showtabline == 2 then
    window_height = window_height - 1
  end
  return vim.api.nvim_win_get_height(winnr or 0) == window_height
end

function M.is_full_width(winnr)
  return vim.api.nvim_win_get_width(winnr or 0) == vim.o.columns
end

function M.at_edge(direction)
  return vim.fn.winnr() == vim.fn.winnr(direction)
end

-- @TODO: implement ignored events and filetypes
function M.should_ignore_window()
  local config = require('lazy-splits.config')
  local filetype = vim.bo.filetype
  local buftype = vim.bo.buftype

  return vim.tbl_contains(config.options.resize.ignored_filetypes, filetype)
    or vim.tbl_contains(config.options.resize.ignored_events, buftype)
end

return M
