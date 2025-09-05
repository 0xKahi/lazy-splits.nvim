local utils = require('lazy-splits.utils')
local config = require('lazy-splits.config')

local M = {}

---@param amount integer?
---@return integer
local function get_resize_amount(amount)
  return amount or config.options.resize.default_amount
end

---@param direction Direction
---@param amount integer?
local function resize_window(direction, amount)
  amount = get_resize_amount(amount)

  -- Don't resize if window is already full width/height in the direction we're trying to resize
  if (direction == 'left' or direction == 'right') and utils.is_full_width() then
    return
  end

  if (direction == 'up' or direction == 'down') and utils.is_full_height() then
    return
  end

  local resize_cmd
  if direction == 'left' then
    resize_cmd = utils.at_edge('l') and string.format('vertical resize +%d', amount)
      or string.format('vertical resize -%d', amount)
  elseif direction == 'right' then
    resize_cmd = utils.at_edge('l') and string.format('vertical resize -%d', amount)
      or string.format('vertical resize +%d', amount)
  elseif direction == 'up' then
    resize_cmd = utils.at_edge('j') and string.format('resize +%d', amount) or string.format('resize -%d', amount)
  elseif direction == 'down' then
    resize_cmd = utils.at_edge('j') and string.format('resize -%d', amount) or string.format('resize +%d', amount)
  end

  if resize_cmd then
    vim.cmd(resize_cmd)
  end
end

function M.left(amount)
  resize_window('left', amount)
end

function M.right(amount)
  resize_window('right', amount)
end

function M.up(amount)
  resize_window('up', amount)
end

function M.down(amount)
  resize_window('down', amount)
end

return M
