local utils = require('lazy-splits.utils')
local config = require('lazy-splits.config')

local M = {}

---@alias Direction "left"|"right"|"up"|"down"

---@param direction Direction
local function wrap_to_edge(direction)
  if direction == 'right' then
    vim.cmd('1wincmd w') -- Go to first window
  elseif direction == 'left' then
    vim.cmd('$wincmd w') -- Go to last window
  elseif direction == 'down' then
    vim.cmd('wincmd t') -- Go to top-left window
  elseif direction == 'up' then
    vim.cmd('wincmd b') -- Go to bottom-right window
  end
end

---@param direction Direction
local function move_cursor(direction)
  local direction_keys = {
    left = 'h',
    right = 'l',
    up = 'k',
    down = 'j',
  }

  local dir_key = direction_keys[direction]
  local at_edge = utils.at_edge(dir_key)

  if not at_edge then
    vim.cmd('wincmd ' .. dir_key)
    -- @TODO: Don't move to ignored windows
    -- if utils.should_ignore_window() then
    --   -- dont move
    -- end
  end

  -- If we didn't move (at edge) and wrap_at_edge is enabled
  if at_edge and config.options.move.wrap_at_edge then
    wrap_to_edge(direction)
  end
end

function M.left()
  move_cursor('left')
end

function M.right()
  move_cursor('right')
end

function M.up()
  move_cursor('up')
end

function M.down()
  move_cursor('down')
end

return M
