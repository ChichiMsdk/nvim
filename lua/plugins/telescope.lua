return {
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = {
      {'nvim-lua/plenary.nvim'},
      {"nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0"},
      {'nvim-telescope/telescope-project.nvim'},
      -- {"nvim-telescope/telescope-file-browser.nvim"},
      -- {'nvim-telescope/telescope-ui-select.nvim'},
    },
    lazy = false,
    enabled = true,
  }
}
