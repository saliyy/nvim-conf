-- Диагностика neotest
local M = {}

function M.debug_info()
  local neotest = require("neotest")
  
  print("╔════════════════════════════════════╗")
  print("║   NEOTEST DIAGNOSTIC INFORMATION   ║")
  print("╚════════════════════════════════════╝")
  
  -- Проверяем адаптеры
  print("\n=== Neotest Adapters ===")
  local adapters = neotest.state.adapter_ids()
  if #adapters == 0 then
    print("⚠️  NO ADAPTERS LOADED!")
  else
    for _, adapter in ipairs(adapters) do
      print("✓ Adapter: " .. adapter)
    end
  end
  
  -- Получаем текущий файл
  local file = vim.fn.expand("%:p")
  print("\n=== Current File ===")
  print("File: " .. file)
  print("Exists: " .. (vim.fn.filereadable(file) == 1 and "✓ Yes" or "✗ No"))
  
  -- Проверяем filetype
  print("\n=== File Info ===")
  print("Filetype: " .. vim.bo.filetype)
  print("Is Go file: " .. (vim.bo.filetype == "go" and "✓ Yes" or "✗ No"))
  
  -- Проверяем наличие go.mod в проекте
  print("\n=== Go Project Info ===")
  local cwd = vim.fn.getcwd()
  print("Working directory: " .. cwd)
  local go_mod = vim.fn.findfile("go.mod", cwd .. ";")
  if go_mod ~= "" then
    print("✓ go.mod found at: " .. go_mod)
  else
    print("⚠️  go.mod NOT FOUND (may not be a Go project)")
  end
  
  -- Проверяем Go binary
  local go_path = vim.fn.exepath("go")
  print("\n=== Go Binary ===")
  if go_path ~= "" then
    print("✓ Go found at: " .. go_path)
    local go_version = vim.fn.system("go version")
    print("Version: " .. go_version:gsub("\n", ""))
  else
    print("✗ Go binary NOT FOUND in PATH!")
  end
  
  -- Пытаемся найти тесты
  print("\n=== Test Detection ===")
  if vim.bo.filetype ~= "go" then
    print("⚠️  Current file is not a Go file")
  else
    -- Проверяем, содержит ли файл функции тестов
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local has_test_func = false
    for _, line in ipairs(lines) do
      if line:match("^func%s+Test") then
        has_test_func = true
        print("✓ Found test function: " .. line:match("^func%s+(Test[^%(]+)"))
      end
    end
    if not has_test_func then
      print("⚠️  No test functions found in current file")
      print("   Test functions must start with 'func Test...'")
    end
  end
  
  -- Пытаемся найти позиции тестов
  print("\n=== Neotest Tree ===")
  local success, tree = pcall(function()
    return neotest.state.positions(file)
  end)
  
  if success and tree then
    print("✓ Test tree found!")
    local count = 0
    local function count_tests(node)
      if node.type == "test" then
        count = count + 1
      end
      for _, child in pairs(node.nodes or {}) do
        count_tests(child)
      end
    end
    count_tests(tree)
    print("Number of tests found: " .. count)
  else
    print("⚠️  No test tree found")
    if not success then
      print("Error: " .. tostring(tree))
    end
  end
  
  print("\n=== Quick Tips ===")
  print("• Use <leader>tt to run test under cursor")
  print("• Use <leader>tf to run all tests in file")
  print("• Use <leader>ts to toggle test summary")
  print("• Use <leader>to to show test output")
  print("\n╚════════════════════════════════════╝\n")
end

return M
