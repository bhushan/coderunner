--- Terminal abstraction layer for CodeRunner
--- Provides unified interface for Snacks.nvim or native terminal
--- @module coderunner.terminal

local M = {}

--- Wrap command with pause prompt
--- @param cmd string Command to wrap
--- @return string Wrapped command
local function with_pause(cmd)
  return cmd .. ' && echo "\\n--- Execution completed. Press any key to continue ---" && read -n 1'
end

--- Open terminal using Snacks.nvim
--- @param cmd string Command to execute
--- @param opts table Terminal options
local function open_snacks_terminal(cmd, opts)
  local snacks = require 'snacks'
  snacks.terminal(cmd, {
    win = {
      width = opts.width,
      height = opts.height,
      border = opts.border,
      title = opts.title,
      title_pos = opts.title_pos or 'center',
    },
  })
end

--- Open native floating terminal
--- @param cmd string Command to execute
--- @param opts table Terminal options
local function open_native_terminal(cmd, opts)
  -- Create buffer
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')

  -- Calculate dimensions
  local width = math.floor(vim.o.columns * opts.width)
  local height = math.floor(vim.o.lines * opts.height)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  -- Window configuration
  local win_opts = {
    relative = 'editor',
    width = width,
    height = height,
    row = row,
    col = col,
    style = 'minimal',
    border = opts.border,
    title = opts.title,
    title_pos = opts.title_pos or 'center',
  }

  -- Open window
  local win = vim.api.nvim_open_win(buf, true, win_opts)

  -- Start terminal
  vim.fn.termopen(cmd, {
    on_exit = function()
      vim.schedule(function()
        if vim.api.nvim_win_is_valid(win) then
          vim.api.nvim_win_close(win, true)
        end
      end)
    end,
  })

  -- Enter insert mode
  vim.cmd 'startinsert'

  -- Close keybindings
  vim.keymap.set('n', 'q', function()
    vim.api.nvim_win_close(win, true)
  end, { buffer = buf, nowait = true })
end

--- Open terminal with command
--- @param cmd string Command to execute
--- @param title string Window title
function M.open(cmd, title)
  local config = require 'coderunner.config'
  local win_config = config.options.window

  local final_cmd = with_pause(cmd)
  local opts = {
    width = win_config.width,
    height = win_config.height,
    border = win_config.border,
    title = title or ' Code Runner ',
    title_pos = win_config.title_pos,
  }

  if config.has_snacks() then
    open_snacks_terminal(final_cmd, opts)
  else
    open_native_terminal(final_cmd, opts)
  end
end

--- Execute inline command (for Lua)
--- @param cmd string Command to execute
function M.execute_inline(cmd)
  vim.cmd 'silent! clear'
  vim.cmd(cmd)
end

return M
