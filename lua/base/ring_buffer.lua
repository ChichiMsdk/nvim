local M = {}

local MAX_SIZE = 20

-- Ring buffer state
M.history = {}
M.index = 0
M.length = 0
M.tracker_active = true

local function show_lists(new, old)
  if old[1] then
    print("Old history\n")
    for i, v in ipairs(old) do
      local buf_name = vim.fn.bufname(old[i])
      print(old[i] .. ": " .. buf_name .. "\n")
    end
  end
  if new[1] then
    print("New history\n")
    for i, v in ipairs(new) do
      local buf_name = vim.fn.bufname(new[i])
      print(new[i] .. ": " .. buf_name .. "\n")
    end
  end
end

function M.reorganize()
  -- Because some buffers go missing/erased.. we need to check the list
  local new_history = {}
  local new_length = 1
  for i, v in ipairs(M.history) do
    if vim.fn.bufexists(M.history[i]) == 1 then
      new_history[new_length] = M.history[i]
      new_length = new_length + 1
    else
      print("Buffer " .. M.history[i] .. " no longer exists.")
    end
  end

  show_lists(M.history, new_history)

  M.history = new_history
  M.index = M.index - (M.length - new_length)
  M.length = new_length
end

local oil_string = "oil:///"
local fn = vim.fn
local api = vim.api

function M.add(bufnr)
  local buf_name = fn.bufname(bufnr)
  local buftype = api.nvim_get_option_value("buftype", {buf = bufnr})

  if buftype ~= "" or buf_name == "" then return end

  -- Prevents oil buffer from interfering..
  if string.match(buf_name, oil_string) then return end

  if M.history[M.index] == bufnr then return end

  M.index = (M.index + 1) % MAX_SIZE
  M.history[M.index] = bufnr
  M.length = M.length + 1
  if M.length > MAX_SIZE then M.length = MAX_SIZE end
  -- M.reorganize()
end

function M.go(offset)
  local new_index = (M.index + offset)
  if new_index < 1 then
    vim.notify("Hit bottom of buffer list.", vim.log.levels.WARN)
    return 
  end
  if new_index > M.length then
    vim.notify("Hit top of buffer list.", vim.log.levels.WARN)
    return
  end
  M.index = new_index

  local bufnr = M.history[M.index]
  if vim.api.nvim_buf_is_valid(bufnr) then
    vim.api.nvim_set_current_buf(bufnr)
  else
    vim.notify("Invalid buffer in history.", vim.log.levels.WARN)
  end
end

function M.reset()
  for i, v in ipairs(M.history) do
    M.history[i] = 0
  end
  if M.length ~= 0 or M.index ~= 0 then
    vim.notify("Buffer list was reset.", vim.log.levels.INFO)
  end
  M.index = 0
  M.length = 0
end

function M.show_list()
  local total = ""
  local list = M.list()
  if M.length == 0 then
    return
  end
  for i, v in ipairs(list) do
    local buf_name = vim.fn.bufname(list[i])
    if buf_name ~= "" or buf_name ~= 0  or list[i] ~= 0 then
      total = total .. list[i] .. ": " .. buf_name .. "\n"
    end
  end
  if total ~= "" or total ~= 0 then
    print(total)
  end
end

function M.list()
  return M.history
end

function M.prev() M.go(-1) end
function M.next() M.go(1) end

return M
