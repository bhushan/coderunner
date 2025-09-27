--- Language configurations for CodeRunner
--- @module coderunner.languages

local M = {}

--- Execution strategies
M.STRATEGIES = {
  TERMINAL = 'terminal',
  INLINE = 'inline',
  BUILD_RUN = 'build_run',
}

--- Built-in language configurations
local LANGUAGES = {
  -- Interpreted
  javascript = { cmd = 'node %', strategy = M.STRATEGIES.TERMINAL, description = 'Node.js execution' },
  typescript = { cmd = 'npx ts-node %', strategy = M.STRATEGIES.TERMINAL, description = 'TypeScript via ts-node' },
  python = { cmd = 'python3 %', strategy = M.STRATEGIES.TERMINAL, description = 'Python 3 execution' },
  php = { cmd = 'php %', strategy = M.STRATEGIES.TERMINAL, description = 'PHP execution' },
  ruby = { cmd = 'ruby %', strategy = M.STRATEGIES.TERMINAL, description = 'Ruby execution' },
  perl = { cmd = 'perl %', strategy = M.STRATEGIES.TERMINAL, description = 'Perl execution' },
  lua = { cmd = 'luafile %', strategy = M.STRATEGIES.INLINE, description = 'Lua inline execution' },

  -- Shell
  sh = { cmd = 'sh %', strategy = M.STRATEGIES.TERMINAL, description = 'Shell script' },
  bash = { cmd = 'bash %', strategy = M.STRATEGIES.TERMINAL, description = 'Bash script' },
  zsh = { cmd = 'zsh %', strategy = M.STRATEGIES.TERMINAL, description = 'Zsh script' },
  fish = { cmd = 'fish %', strategy = M.STRATEGIES.TERMINAL, description = 'Fish script' },

  -- Compiled (simple)
  go = { cmd = 'go run %', strategy = M.STRATEGIES.TERMINAL, description = 'Go execution' },
  rust = { cmd = 'cargo run', strategy = M.STRATEGIES.TERMINAL, description = 'Rust via Cargo' },

  -- Compiled (build+run)
  c = { cmd = 'gcc % -o /tmp/c_out && /tmp/c_out', strategy = M.STRATEGIES.BUILD_RUN, description = 'C compilation' },
  cpp = {
    cmd = 'g++ -std=c++17 % -o /tmp/cpp_out && /tmp/cpp_out',
    strategy = M.STRATEGIES.BUILD_RUN,
    description = 'C++ compilation',
  },
  java = { cmd = 'javac % && java %:t:r', strategy = M.STRATEGIES.BUILD_RUN, description = 'Java compilation' },
  kotlin = {
    cmd = 'kotlinc % -include-runtime -d %:t:r.jar && java -jar %:t:r.jar',
    strategy = M.STRATEGIES.BUILD_RUN,
    description = 'Kotlin compilation',
  },

  -- Other
  scala = { cmd = 'scala %', strategy = M.STRATEGIES.TERMINAL, description = 'Scala execution' },
  cs = { cmd = 'dotnet run', strategy = M.STRATEGIES.TERMINAL, description = 'C# via dotnet' },
  fsharp = { cmd = 'dotnet run', strategy = M.STRATEGIES.TERMINAL, description = 'F# via dotnet' },
  haskell = { cmd = 'runhaskell %', strategy = M.STRATEGIES.TERMINAL, description = 'Haskell execution' },
  elixir = { cmd = 'elixir %', strategy = M.STRATEGIES.TERMINAL, description = 'Elixir execution' },
  erlang = { cmd = 'escript %', strategy = M.STRATEGIES.TERMINAL, description = 'Erlang execution' },
  dart = { cmd = 'dart %', strategy = M.STRATEGIES.TERMINAL, description = 'Dart execution' },
  swift = { cmd = 'swift %', strategy = M.STRATEGIES.TERMINAL, description = 'Swift execution' },
  r = { cmd = 'Rscript %', strategy = M.STRATEGIES.TERMINAL, description = 'R script' },
  julia = { cmd = 'julia %', strategy = M.STRATEGIES.TERMINAL, description = 'Julia execution' },
  nim = { cmd = 'nim compile --run %', strategy = M.STRATEGIES.TERMINAL, description = 'Nim compilation' },
  zig = { cmd = 'zig run %', strategy = M.STRATEGIES.TERMINAL, description = 'Zig execution' },
  asm = {
    cmd = 'nasm -f elf64 % -o /tmp/asm_out.o && ld /tmp/asm_out.o -o /tmp/asm_out && /tmp/asm_out',
    strategy = M.STRATEGIES.BUILD_RUN,
    description = 'NASM assembly',
  },

  -- Validation
  json = { cmd = 'jq . %', strategy = M.STRATEGIES.TERMINAL, description = 'JSON validation' },
  yaml = { cmd = 'yamllint %', strategy = M.STRATEGIES.TERMINAL, description = 'YAML validation' },
  xml = { cmd = 'xmllint --format %', strategy = M.STRATEGIES.TERMINAL, description = 'XML validation' },
}

--- Get language configuration
--- @param filetype string Language identifier
--- @return table|nil Language configuration
function M.get(filetype)
  local config = require 'coderunner.config'
  return config.options.languages[filetype] or LANGUAGES[filetype]
end

--- Get all supported languages (sorted)
--- @return table[] Language configurations
function M.get_all()
  local langs = {}
  for ft, cfg in pairs(LANGUAGES) do
    table.insert(langs, vim.tbl_extend('force', { filetype = ft }, cfg))
  end

  table.sort(langs, function(a, b)
    return a.filetype < b.filetype
  end)
  return langs
end

--- Add custom language
--- @param filetype string Language identifier
--- @param lang_config table Language configuration
function M.add(filetype, lang_config)
  local config = require 'coderunner.config'
  config.options.languages[filetype] = lang_config
  vim.notify(string.format('Added support for %s', filetype), vim.log.levels.INFO)
end

return M
