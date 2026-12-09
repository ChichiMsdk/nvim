vim.g.term_open = false
vim.g.cmdFile = '.cmds'
vim.g.makeFile = '.make'

local remap_path = vim.g.myvimrc .. "/lua/remap.vim"

vim.cmd('source ' .. remap_path)
---------------------------------- functions -----------------------------------
local create_command = vim.api.nvim_create_user_command
-- Redirect output of command to scratch buffer
function Redir(input)
    if input == nil then
      return
    elseif input == "scratch" then
      input = "echo('')"
    end

    local cmd = vim.api.nvim_exec(input, true)
    local output = {}
    for line in cmd:gmatch("[^\n\r]+") do
      table.insert(output, line)
    end
    local buf = vim.api.nvim_create_buf(true, true)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, output)
    vim.api.nvim_win_set_buf(0, buf)
end
create_command('Redir', function(opts) Redir(opts.args) end, {nargs = 1, complete="command"})

-- 'cd' utility function
function Mycd(cmd)
  local current_d = vim.fn.expand('%:p:h')
  if current_d then
    vim.cmd(cmd .. ' ' .. current_d)
  end
end
create_command('Ktd', function(opts) Mycd("tcd") end, {nargs = 0})
create_command('KTd', function(opts) Mycd("tcd") end, {nargs = 0})
create_command('Kwd', function(opts) Mycd("lcd") end, {nargs = 0})
create_command('KWd', function(opts) Mycd("lcd") end, {nargs = 0})
create_command('Kcd', function(opts) Mycd("cd") end, {nargs = 0})
create_command('KCd', function(opts) Mycd("cd") end, {nargs = 0})

function SendCommandToggleTerm()
  local command = vim.g.default_command
  if command then
  local siu = "TermExec open=0 cmd=" .. "\"" .. command .. "\""
    vim.cmd(siu)
  else
    print("No command found. Specify one with 'let g:default_command'.")
  end
end

function _Wincmd1x_toggle()
  if Wincmd1x:is_float() and Wincmd1x:is_open() then
    Wincmd1x:open(120, "vertical")
    -- Wincmd1x:toggle(10, "horizontal")
    vim.cmd("startinsert")
  elseif Wincmd1x:is_open() then
    Wincmd1x:close()
  else
    Wincmd1x:open(120, "vertical")
    -- Wincmd1x:open(10, "horizontal")
    vim.cmd("startinsert")
    -- vim.cmd[[wincmd H]]
  end
end

function _Wincmd2x_toggle()
  if Wincmd1x:is_split() and Wincmd1x:is_open() then
    Wincmd1x:close()
    Wincmd1x:open(10, "float")
  else
    Wincmd1x:toggle(10, "float")
  end
end
