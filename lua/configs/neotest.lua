-- Явно проверяем загрузку адаптера
local status_ok, neotest = pcall(require, "neotest")
if not status_ok then
  vim.notify("Neotest not loaded!", vim.log.levels.ERROR)
  return {}
end

local status_ok_go, neotest_go = pcall(require, "neotest-go")
if not status_ok_go then
  vim.notify("Neotest-go not loaded!", vim.log.levels.ERROR)
  return {}
end

vim.notify("✓ Neotest and neotest-go loaded", vim.log.levels.INFO)

-- Создаем адаптер явно
local go_adapter = neotest_go({
  experimental = {
    test_table = true,
  },
  args = { "-count=1", "-timeout=60s", "-v" },
  recursive_run = true,
})

neotest.setup({
  adapters = {
    go_adapter,
  },
  -- Включаем логирование для диагностики
  log_level = vim.log.levels.DEBUG,
  discovery = {
    enabled = true,
    concurrent = 1,
  },
  diagnostic = {
    enabled = true,
    severity = vim.diagnostic.severity.ERROR,
  },
  floating = {
    border = "rounded",
    max_height = 0.6,
    max_width = 0.6,
    options = {},
  },
  status = {
    enabled = true,
    virtual_text = true,
    signs = true,
  },
  output = {
    enabled = true,
    open_on_run = true,  -- Изменено на true для показа вывода
  },
  output_panel = {
    enabled = true,
    open = "botright split | resize 15",
  },
  quickfix = {
    enabled = true,
    open = false,
  },
  icons = {
    passed = "✓",
    running = "●",
    failed = "✗",
    skipped = "○",
    unknown = "?",
    watching = "👁",
  },
  -- Добавляем автокоманду для автоматического обнаружения тестов
  summary = {
    enabled = true,
    animated = true,
    follow = true,
    expand_errors = true,
    open = "botright vsplit | vertical resize 50",
    mappings = {
      expand = { "<CR>", "<2-LeftMouse>" },
      expand_all = "e",
      output = "o",
      short = "O",
      attach = "a",
      jumpto = "i",
      stop = "u",
      run = "r",
      debug = "d",
      mark = "m",
      clear_marked = "M",
      target = "t",
      clear_target = "T",
      next_failed = "J",
      prev_failed = "K",
    },
  },
})

return {}
