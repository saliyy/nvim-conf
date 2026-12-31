-- Вспомогательные функции для работы с neotest
local M = {}

-- Функция для проверки и построения дерева тестов
function M.ensure_test_tree()
  local neotest = require("neotest")
  local file = vim.fn.expand('%:p')
  
  -- Проверяем, что это Go файл
  if vim.bo.filetype ~= 'go' then
    vim.notify("Not a Go file!", vim.log.levels.WARN)
    return false
  end
  
  -- Проверяем, что файл существует
  if vim.fn.filereadable(file) ~= 1 then
    vim.notify("File not readable: " .. file, vim.log.levels.ERROR)
    return false
  end
  
  -- Пытаемся получить дерево
  local success, tree = pcall(function()
    return neotest.state.positions(file)
  end)
  
  if not success then
    vim.notify("Error getting test tree: " .. tostring(tree), vim.log.levels.ERROR)
    return false
  end
  
  if not tree then
    vim.notify("No test tree found. Make sure:\n" ..
              "1. File ends with _test.go\n" ..
              "2. Contains func Test... functions\n" ..
              "3. go.mod exists in project root", vim.log.levels.WARN)
    return false
  end
  
  return true
end

-- Безопасный запуск теста с проверкой дерева
function M.safe_run_test()
  if not M.ensure_test_tree() then
    vim.notify("Cannot run test - tree not found", vim.log.levels.ERROR)
    return
  end
  
  local neotest = require("neotest")
  neotest.run.run()
end

-- Безопасный запуск отладки
function M.safe_debug_test()
  if not M.ensure_test_tree() then
    vim.notify("Cannot debug - tree not found", vim.log.levels.ERROR)
    return
  end
  
  local neotest = require("neotest")
  
  -- Получаем текущую позицию
  local file = vim.fn.expand('%:p')
  local line = vim.fn.line('.')
  
  vim.notify("Starting debug for test at line " .. line, vim.log.levels.INFO)
  
  -- Запускаем отладку
  local success, err = pcall(function()
    neotest.run.run({strategy = "dap"})
  end)
  
  if not success then
    vim.notify("Debug failed: " .. tostring(err), vim.log.levels.ERROR)
    vim.notify("Trying direct go test...", vim.log.levels.INFO)
    
    -- Получаем имя теста под курсором
    local test_name = M.get_test_name_at_cursor()
    if test_name then
      -- Запускаем go test напрямую с dlv
      vim.cmd(string.format("!dlv test -- -test.run %s", test_name))
    end
  end
end

-- Получить имя теста под курсором
function M.get_test_name_at_cursor()
  local line = vim.fn.line('.')
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  
  -- Ищем вверх от текущей строки функцию Test
  for i = line, 1, -1 do
    local match = lines[i]:match("^func%s+(Test%w+)")
    if match then
      return match
    end
  end
  
  return nil
end

-- Показать информацию о тестах в файле
function M.show_tests()
  local neotest = require("neotest")
  local file = vim.fn.expand('%:p')
  
  vim.notify("Scanning for tests in: " .. vim.fn.expand('%:t'), vim.log.levels.INFO)
  
  local success, tree = pcall(function()
    return neotest.state.positions(file)
  end)
  
  if not success or not tree then
    vim.notify("No tests found in this file", vim.log.levels.WARN)
    return
  end
  
  -- Собираем тесты
  local tests = {}
  local function collect_tests(node)
    if node.type == "test" then
      table.insert(tests, node.name)
    end
    for _, child in pairs(node.nodes or {}) do
      collect_tests(child)
    end
  end
  
  collect_tests(tree)
  
  if #tests == 0 then
    vim.notify("No tests found", vim.log.levels.WARN)
  else
    local msg = "Found " .. #tests .. " test(s):\n" .. table.concat(tests, "\n")
    vim.notify(msg, vim.log.levels.INFO)
  end
end

-- Запустить go test напрямую (без neotest) для текущей функции
function M.run_go_test_directly()
  local test_name = M.get_test_name_at_cursor()
  local current_file = vim.fn.expand('%:p')
  local current_dir = vim.fn.expand('%:p:h')  -- Директория текущего файла
  
  -- Если есть имя теста, запускаем конкретный тест
  if test_name then
    vim.notify("Running test: " .. test_name .. " in " .. vim.fn.fnamemodify(current_dir, ':~'), vim.log.levels.INFO)
    -- Запускаем в директории текущего файла
    vim.cmd("split | terminal cd " .. vim.fn.shellescape(current_dir) .. " && go test -v -run " .. test_name)
    vim.cmd("resize 15")
  else
    -- Если нет конкретного теста, запускаем все тесты в текущем пакете
    if vim.bo.filetype == "go" then
      vim.notify("Running all tests in package: " .. vim.fn.fnamemodify(current_dir, ':t'), vim.log.levels.INFO)
      vim.cmd("split | terminal cd " .. vim.fn.shellescape(current_dir) .. " && go test -v")
      vim.cmd("resize 15")
    else
      vim.notify("Not a Go file", vim.log.levels.WARN)
    end
  end
end

-- Запустить все тесты в проекте
function M.run_all_tests_directly()
  local root = vim.fn.getcwd()
  
  -- Проверяем наличие go.mod
  local go_mod = vim.fn.findfile("go.mod", root)
  if go_mod == "" then
    vim.notify("go.mod not found in project root", vim.log.levels.WARN)
    return
  end
  
  vim.notify("Running all tests in project...", vim.log.levels.INFO)
  -- Используем ./... для запуска всех тестов в подкаталогах
  vim.cmd("split | terminal cd " .. vim.fn.shellescape(root) .. " && go test -v ./...")
  vim.cmd("resize 15")
end

-- Запустить тесты в текущем пакете
function M.run_package_tests_directly()
  local current_dir = vim.fn.expand('%:p:h')
  
  if vim.bo.filetype ~= "go" then
    vim.notify("Not a Go file", vim.log.levels.WARN)
    return
  end
  
  local package_name = vim.fn.fnamemodify(current_dir, ':t')
  vim.notify("Running all tests in package: " .. package_name, vim.log.levels.INFO)
  
  vim.cmd("split | terminal cd " .. vim.fn.shellescape(current_dir) .. " && go test -v")
  vim.cmd("resize 15")
end

return M

