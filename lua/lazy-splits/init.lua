local config = require('lazy-splits.config')

local M = {}

-- Setup function
function M.setup(opts)
  config.setup(opts)
end

-- Nested API structure
M.resize = require('lazy-splits.resize')
M.move = require('lazy-splits.movement')

return M