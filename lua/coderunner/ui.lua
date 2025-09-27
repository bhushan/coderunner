--- UI components for CodeRunner
--- @module coderunner.ui

local M = {}
local languages = require 'coderunner.languages'

--- Get icon for execution strategy
--- @param strategy string Execution strategy
--- @return string Icon
local function get_strategy_icon(strategy)
  if strategy == languages.STRATEGIES.INLINE then
    return '󱖫'
  end
  if strategy == languages.STRATEGIES.BUILD_RUN then
    return ''
  end
  return ''
end

--- Show supported languages in floating window
--- @param langs table[] Language configurations
function M.show_languages(langs)
  local lines = { 'Supported Languages:', '' }

  for _, lang in ipairs(langs) do
    local icon = get_strategy_icon(lang.strategy)
    table.insert(lines, string.format('  %s %-12s %s', icon, lang.filetype, lang.description))
  end

  table.insert(lines, '')
  table.insert(lines, 'Icons: 󱖫 = inline,  = build+run,  = terminal')

  -- Create buffer
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.api.nvim_buf_set_option(buf, 'filetype', 'markdown')
  vim.api.nvim_buf_set_option(buf, 'modifiable', false)
  vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')

  -- Window dimensions
  local width = 80
  local height = math.min(#lines + 2, 30)
  local opts = {
    relative = 'editor',
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = 'minimal',
    border = 'rounded',
    title = ' CodeRunner - Supported Languages ',
    title_pos = 'center',
  }

  local win = vim.api.nvim_open_win(buf, true, opts)

  -- Close keybindings
  local function close()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  vim.keymap.set('n', 'q', close, { buffer = buf, silent = true, nowait = true })
  vim.keymap.set('n', '<Esc>', close, { buffer = buf, silent = true, nowait = true })
end

return M
