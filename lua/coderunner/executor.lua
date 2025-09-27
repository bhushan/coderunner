--- Execution logic for CodeRunner
--- @module coderunner.executor

local M = {}
local terminal = require 'coderunner.terminal'
local languages = require 'coderunner.languages'

--- Execute language configuration
--- @param lang_config table Language configuration
--- @param filetype string Language identifier
function M.execute(lang_config, filetype)
  local cmd = vim.fn.expandcmd(lang_config.cmd)
  local filename = vim.fn.expand '%:t'
  local title = string.format(' Running %s: %s ', filetype, filename)

  if lang_config.strategy == languages.STRATEGIES.INLINE then
    terminal.execute_inline(cmd)
  else
    terminal.open(cmd, title)
  end
end

--- Execute custom command
--- @param cmd string Custom command
--- @param filetype string Language identifier
function M.execute_custom(cmd, filetype)
  local filename = vim.fn.expand '%:t'
  local title = string.format(' Custom Run (%s): %s ', filetype, filename)
  terminal.open(cmd, title)
end

return M
