<div align="center">

# `lazy-splits.nvim`

</div>

a simple and lightweight plugin to help you manage Neovim splits, move between them easily and resize them quickly.

## Installation

```lua
return {
 '0xKahi/lazy-splits.nvim',
  keys = {
    {
      '<C-h>',
      function()
        require('lazy-splits').move.left()
      end,
      { desc = 'navigate left pane', mode = { 'n' } },
    },
    {
      '<C-j>',
      function()
        require('lazy-splits').move.down()
      end,
      { desc = 'navigate down pane', mode = { 'n' } },
    },
    {
      '<C-k>',
      function()
        require('lazy-splits').move.up()
      end,
      { desc = 'navigate up pane', mode = { 'n' } },
    },
    {
      '<C-l>',
      function()
        require('lazy-splits').move.right()
      end,
      { desc = 'navigate right pane', mode = { 'n' } },
    },
    {
      '<A-h>',
      function()
        require('lazy-splits').resize.left()
      end,
      { desc = 'resize left', mode = { 'n' } },
    },
    {
      '<A-j>',
      function()
        require('lazy-splits').resize.down()
      end,
      { desc = 'resize down', mode = { 'n' } },
    },
    {
      '<A-k>',
      function()
        require('lazy-splits').resize.up()
      end,
      { desc = 'resize up', mode = { 'n' } },
    },
    {
      '<A-l>',
      function()
        require('lazy-splits').resize.right()
      end,
      { desc = 'resize right', mode = { 'n' } },
    },
  },
  opts = {
    resize = {
      default_amount = 3,
    },
    move = {
      wrap_at_edge = true,
    },
  },
}
```

## Features

### Movement

- `wrap_at_edge`: When enabled, moving past the edge of the screen will wrap around to the opposite side.

## TODO
- [ ] ignore filetypes 
- [ ] ignore buffer events

Other alternative plugins to do this include:
- [smart-splits.nvim](https://github.com/mrjones2014/smart-splits.nvim)
