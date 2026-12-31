vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "nvchad.autocmds"
require("configs.cpp").setup()

vim.schedule(function()
  require "mappings"
end)

-- Гарантируем включение относительной нумерации при старте
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.opt.number = true
    vim.opt.relativenumber = true
  end,
})

-- Команды для диагностики neotest
vim.api.nvim_create_user_command('NeotestDiag', function()
  vim.cmd('luafile ' .. vim.fn.stdpath('config') .. '/test_neotest.lua')
end, { desc = "Run neotest diagnostics" })

vim.api.nvim_create_user_command('NeotestReload', function()
  -- Перезагружаем neotest конфигурацию
  package.loaded['configs.neotest'] = nil
  package.loaded['neotest'] = nil
  package.loaded['neotest-go'] = nil

  vim.notify("Reloading neotest...", vim.log.levels.INFO)

  local ok, err = pcall(function()
    require('configs.neotest')
  end)

  if ok then
    vim.notify("✓ Neotest reloaded successfully", vim.log.levels.INFO)
  else
    vim.notify("✗ Failed to reload: " .. tostring(err), vim.log.levels.ERROR)
  end
end, { desc = "Reload neotest configuration" })
