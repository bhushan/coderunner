--- Configuration management for CodeRunner
--- @module coderunner.config

local M = {}

--- Default configuration
M.defaults = {
  -- Use Snacks.nvim if available
  use_snacks = true,

  -- Auto-save before execution
  auto_save = true,

  -- Terminal window configuration
  window = {
    width = 0.8,
    height = 0.8,
    border = 'rounded',
    title_pos = 'center',
  },

  -- Custom language configurations
  languages = {},
}

--- Current options (merged defaults + user config)
M.options = {}

--- Setup configuration
--- @param opts table User configuration
function M.setup(opts)
  M.options = vim.tbl_deep_extend('force', {}, M.defaults, opts or {})
end

--- Get configuration option
--- @param key string Configuration key
--- @return any Configuration value
function M.get(key)
  return M.options[key]
end

--- Check if Snacks.nvim is available and enabled
--- @return boolean
function M.has_snacks()
  return M.options.use_snacks and pcall(require, 'snacks')
end

return M
