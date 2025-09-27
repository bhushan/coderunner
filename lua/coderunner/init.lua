--- CodeRunner.nvim - Modern code execution for Neovim
--- @module coderunner

local M = {}

local config = require 'coderunner.config'
local languages = require 'coderunner.languages'
local executor = require 'coderunner.executor'
local ui = require 'coderunner.ui'

--- Setup plugin with user configuration
--- @param opts table|nil Configuration options
function M.setup(opts)
  config.setup(opts or {})
end

--- Run current buffer using configured language settings
function M.run_code()
  if config.options.auto_save then
    vim.cmd 'w'
  end

  local filetype = vim.bo.filetype
  local lang_config = languages.get(filetype)

  if not lang_config then
    vim.notify(string.format('FileType "%s" is not supported', filetype), vim.log.levels.WARN)
    vim.notify('Use :CodeRunList to see supported languages', vim.log.levels.INFO)
    return
  end

  executor.execute(lang_config, filetype)
end

--- Run with custom command input
function M.run_code_with_input()
  if config.options.auto_save then
    vim.cmd 'w'
  end

  local filetype = vim.bo.filetype
  local lang_config = languages.get(filetype)

  if not lang_config then
    vim.notify(string.format('FileType "%s" is not supported', filetype), vim.log.levels.WARN)
    return
  end

  local default_cmd = vim.fn.expandcmd(lang_config.cmd)

  vim.ui.input({
    prompt = string.format('Command (%s): ', filetype),
    default = default_cmd,
    completion = 'shellcmd',
  }, function(input)
    if input and input ~= '' then
      executor.execute_custom(input, filetype)
    end
  end)
end

--- Display supported languages
function M.list_supported_languages()
  ui.show_languages(languages.get_all())
end

--- Add custom language configuration
--- @param filetype string Language identifier
--- @param lang_config table Language configuration
function M.add_language(filetype, lang_config)
  languages.add(filetype, lang_config)
end

--- Get all supported languages
--- @return table[] Language configurations
function M.get_supported_languages()
  return languages.get_all()
end

return M
