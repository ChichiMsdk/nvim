local builtin      = require'telescope.builtin'
local sorters      = require'telescope.sorters'
local finders      = require'telescope.finders'
local actions      = require'telescope.actions'
local previewers   = require'telescope.previewers'
local lga_actions  = require("telescope-live-grep-args.actions")
local action_state = require'telescope.actions.state'
local transform_mod = require'telescope.actions.mt'.transform_mod

local find_files_selection = {}
local generic_selection = {}

local function send_qf_open_qf(prompt_bufnr)
  actions.send_to_qflist(prompt_bufnr)
  -- actions.open_qflist(prompt_bufnr)
end

generic_selection.a1 = function(prompt_bufnr)
  local entry = action_state.get_selected_entry()
  local entry_path = entry["filename"]
  local row = entry["lnum"]
  local col = entry["col"]
  send_qf_open_qf(prompt_bufnr)
  -- print(vim.inspect(entry))

  vim.cmd('wincmd p')
  vim.cmd.edit({ args = {entry_path} })
  vim.fn.cursor(row, col)
end

find_files_selection.a1 = function(prompt_bufnr) 
  actions.file_edit(prompt_bufnr)
  --[[
  local entry = action_state.get_selected_entry()
  local entry_path = entry[1]
  send_qf_open_qf(prompt_bufnr)
  vim.cmd('wincmd p')
  vim.cmd.edit({ args = {entry_path} })
  --]]
end

generic_selection = transform_mod(generic_selection)
find_files_selection = transform_mod(find_files_selection)
local my_action = find_files_selection.a1

require('telescope').setup {
  pickers = {
    buffers    = { 
      initial_mode = "insert",
      sort_lastused = "true",
      sort_mru = "true",
      mappings = {
        i = {
        ["<Del>"]    = actions.delete_buffer,
        },
      },
    },
    find_files = {
      initial_mode = "insert",
      mappings = {
        i = {
          ["<Enter>"]  = find_files_selection.a1,
        }
      },
    },
    live_grep  = { initial_mode = "insert", },
    grep_string = { initial_mode = "insert", },
  },
  extensions = {
    fzf = {
      fuzzy = true,
      override_generic_sorter = true,
      override_file_sorter = true,
      case_mode = "smart_case",
    },
    project = {
      base_dirs = { 'C:/devel/harir', },
      mappings = { i = { ['<ESC>'] = {"<esc>", type = "command"}, } },
    },
    live_grep_args = {
      auto_quoting = true,
      initial_mode = "insert",
      mappings = { i = { ["<C-k>"] = lga_actions.quote_prompt(), }, },
    },
  },
  defaults = {
    mappings = {
      i = {
        ["<PageDown>"] = actions.cycle_history_next,
        ["<PageUp>"]   = actions.cycle_history_prev,
        ["<C-Down>"] = actions.cycle_history_next,
        ["<C-Up>"]   = actions.cycle_history_prev,

        ["<ESC>"]    = actions.close,
        ["<C-q>"]    = actions.send_to_loclist + actions.open_loclist,
        ["<C-S-q>"]  = actions.add_selected_to_loclist,
      },
    },
    initial_mode = "normal",
    wrap_results = true,
    vimgrep_arguments = {
      'rg',
      '--color=never',
      '--no-heading',
      '--with-filename',
      '--line-number',
      '--column',
      '--smart-case',
      '--ignore-file',
      '.gitignore',
      '--ignore-file',
      '.ignore'
    },
    path_display = { "relative", },
    preview            = true,
    previewer          = true,
    file_previewer     = previewers.vim_buffer_cat.new,
    grep_previewer     = previewers.vim_buffer_vimgrep.new,
    qflist_previewer   = previewers.vim_buffer_qflist.new,
    selection_strategy = "reset",
    layout_strategy    = 'vertical',
    layout_config = {
      bottom_pane = {
        anchor = "SE",
        prompt_position = "top",
        mirror = true,
        height = 0.30,
        width = 0.30,
        height = 10,
        width = 10,
      },
      vertical = {
        mirror = true,
        preview_cutoff = 10,
        preview_width = 90,
        preview_height = 0.5,
        width = 0.5,
        height = 0.7,
      },
      flex = { flip_columns = 110, },
    },
  },
}

require'telescope'.load_extension('project')
require'telescope'.load_extension('fzf')
require'telescope'.load_extension('live_grep_args')

vim.api.nvim_create_autocmd("User", {
  pattern = "TelescopePreviewerLoaded",
  callback = function(args)
    vim.wo.wrap = true
  end,
})
