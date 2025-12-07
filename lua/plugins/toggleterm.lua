return {
  'akinsho/toggleterm.nvim',
  version = "*",
  lazy = false,
  enabled = true,
  config = function()
    require("toggleterm").setup{
      shell = vim.o.shell,
      autocdhir = true,
    }
    local Terminal = require('toggleterm.terminal').Terminal

    Wincmd1x = Terminal:new({
      autochdir = true,
      shell = vim.o.shell,
      count = 1,
      start_in_insert = true,
    })
  end,
}
