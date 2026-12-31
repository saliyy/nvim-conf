-- Скрипт для диагностики neotest
-- Запустите в Neovim: :luafile test_neotest.lua

print("╔═══════════════════════════════════════════════════════════╗")
print("║           🔍 NEOTEST ДИАГНОСТИКА                          ║")
print("╚═══════════════════════════════════════════════════════════╝\n")

-- 1. Проверка загрузки neotest
print("1️⃣  Checking neotest...")
local neotest_ok, neotest = pcall(require, "neotest")
if not neotest_ok then
  print("❌ neotest не загружен: " .. tostring(neotest))
  return
end
print("✅ neotest загружен")

-- 2. Проверка neotest-go
print("\n2️⃣  Checking neotest-go...")
local neotest_go_ok, neotest_go = pcall(require, "neotest-go")
if not neotest_go_ok then
  print("❌ neotest-go не загружен: " .. tostring(neotest_go))
  return
end
print("✅ neotest-go загружен")

-- 3. Проверка адаптеров
print("\n3️⃣  Checking adapters...")
local adapters = neotest.state.adapter_ids()
if #adapters == 0 then
  print("❌ НЕТ АДАПТЕРОВ!")
  print("   Это основная проблема. neotest не видит neotest-go")
else
  print("✅ Найдено адаптеров: " .. #adapters)
  for _, adapter in ipairs(adapters) do
    print("   📦 " .. adapter)
  end
end

-- 4. Проверка treesitter
print("\n4️⃣  Checking treesitter...")
local ts_ok, ts_parsers = pcall(require, "nvim-treesitter.parsers")
if ts_ok then
  print("✅ treesitter загружен")
  local go_parser = ts_parsers.get_parser_configs()["go"]
  if go_parser then
    print("✅ Go parser найден")
  else
    print("❌ Go parser НЕ НАЙДЕН")
  end
else
  print("❌ treesitter не загружен")
end

-- 5. Проверка текущего файла
print("\n5️⃣  Checking current file...")
local file = vim.fn.expand('%:p')
local filetype = vim.bo.filetype

print("   📄 Файл: " .. (file ~= "" and file or "НЕТ ОТКРЫТОГО ФАЙЛА"))
print("   📝 Тип: " .. filetype)

if filetype == "go" then
  print("✅ Go файл")
  
  -- Проверка содержимого
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local has_test = false
  local test_funcs = {}
  
  for i, line in ipairs(lines) do
    local test_name = line:match("^func%s+(Test%w+)")
    if test_name then
      has_test = true
      table.insert(test_funcs, test_name .. " (line " .. i .. ")")
    end
  end
  
  if has_test then
    print("✅ Найдены тестовые функции:")
    for _, func in ipairs(test_funcs) do
      print("   🧪 " .. func)
    end
  else
    print("⚠️  НЕТ тестовых функций")
    print("   Функции должны начинаться с 'func Test'")
  end
else
  print("⚠️  Не Go файл (тип: " .. filetype .. ")")
end

-- 6. Проверка go.mod
print("\n6️⃣  Checking go.mod...")
local cwd = vim.fn.getcwd()
local go_mod = vim.fn.findfile("go.mod", cwd .. ";")
if go_mod ~= "" then
  print("✅ go.mod найден: " .. go_mod)
else
  print("⚠️  go.mod НЕ НАЙДЕН в " .. cwd)
end

-- 7. Попытка получить дерево тестов
print("\n7️⃣  Checking test tree...")
if file ~= "" and filetype == "go" then
  local tree_ok, tree = pcall(function()
    return neotest.state.positions(file)
  end)
  
  if tree_ok and tree then
    print("✅ Дерево тестов построено!")
    
    -- Считаем тесты
    local test_count = 0
    local function count_tests(node)
      if node.type == "test" then
        test_count = test_count + 1
      end
      for _, child in pairs(node.nodes or {}) do
        count_tests(child)
      end
    end
    count_tests(tree)
    
    print("   📊 Найдено тестов в дереве: " .. test_count)
  else
    print("❌ НЕ УДАЛОСЬ ПОСТРОИТЬ ДЕРЕВО")
    print("   Ошибка: " .. tostring(tree))
  end
else
  print("⚠️  Пропущено (не Go файл или файл не открыт)")
end

-- 8. Проверка команды go
print("\n8️⃣  Checking Go installation...")
local go_path = vim.fn.exepath("go")
if go_path ~= "" then
  print("✅ Go найден: " .. go_path)
  local go_version = vim.fn.system("go version"):gsub("\n", "")
  print("   📌 " .. go_version)
else
  print("❌ Go НЕ НАЙДЕН в PATH")
end

print("\n╔═══════════════════════════════════════════════════════════╗")
print("║                    💡 РЕКОМЕНДАЦИИ                        ║")
print("╚═══════════════════════════════════════════════════════════╝")

if #adapters == 0 then
  print("\n❗ КРИТИЧЕСКАЯ ПРОБЛЕМА: Нет адаптеров!")
  print("   Решение:")
  print("   1. Перезапустите Neovim")
  print("   2. Выполните :Lazy sync")
  print("   3. Проверьте, что в plugins/init.lua есть neotest-go")
end

if filetype ~= "go" then
  print("\n📝 Откройте Go тестовый файл:")
  print("   :e " .. vim.fn.stdpath("config") .. "/example_test.go")
end

print("\n🚀 Альтернативный запуск тестов:")
print("   <leader>tg - Прямой go test (обход neotest)")
print("   <leader>th - Показать шпаргалку\n")

