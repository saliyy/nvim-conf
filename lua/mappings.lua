require "nvchad.mappings"

-- add yours here
require('telescope').setup{}

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- ═══════════════════════════════════════════════════════════
-- 🤖 AI ASSISTANT (Claude Code)
-- ═══════════════════════════════════════════════════════════
map('n', '<leader>cc', '<cmd>ClaudeCode<CR>',
  { noremap = true, silent = true, desc = "Toggle Claude Code (floating)" })

-- ═══════════════════════════════════════════════════════════
-- 🎨 ТЕМЫ (Theme Switcher)
-- ═══════════════════════════════════════════════════════════

-- Открыть меню выбора темы (NvChad встроенное)
map('n', '<leader>cs', '<cmd>Telescope themes<CR>', 
  { noremap = true, silent = true, desc = "Change colorscheme/theme" })

-- Альтернативный быстрый доступ
map('n', '<leader>tc', '<cmd>Telescope themes<CR>', 
  { noremap = true, silent = true, desc = "Theme chooser" })

-- ═══════════════════════════════════════════════════════════
-- 📊 НУМЕРАЦИЯ СТРОК
-- ═══════════════════════════════════════════════════════════

-- Включить нумерацию принудительно (если не показывается)
map('n', '<leader>ne', function()
  vim.opt.number = true
  vim.opt.relativenumber = true
  vim.notify("📊 Line numbers enabled: relative", vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Enable line numbers" })

-- Переключение между относительной и абсолютной нумерацией
map('n', '<leader>nr', function()
  vim.opt.number = true  -- Всегда показываем номера
  vim.opt.relativenumber = not vim.opt.relativenumber:get()
  
  if vim.opt.relativenumber:get() then
    vim.notify("📊 Relative line numbers (для прыжков)", vim.log.levels.INFO)
  else
    vim.notify("📊 Absolute line numbers", vim.log.levels.INFO)
  end
end, { noremap = true, silent = true, desc = "Toggle relative/absolute line numbers" })

-- Полное выключение/включение нумерации
map('n', '<leader>nn', function()
  if vim.opt.number:get() or vim.opt.relativenumber:get() then
    vim.opt.number = false
    vim.opt.relativenumber = false
    vim.notify("📊 Line numbers: OFF", vim.log.levels.INFO)
  else
    vim.opt.number = true
    vim.opt.relativenumber = true
    vim.notify("📊 Line numbers: ON (relative)", vim.log.levels.INFO)
  end
end, { noremap = true, silent = true, desc = "Toggle all line numbers on/off" })

map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { noremap = true, silent = true })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { noremap = true, silent = true })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { noremap = true, silent = true })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { noremap = true, silent = true })
-- ═══════════════════════════════════════════════════════════
-- 🔄 ПОИСК И ЗАМЕНА (VSCode style + Vim style)
-- ═══════════════════════════════════════════════════════════

-- ⭐ VSCode стиль - интерактивная панель замены (Spectre)
-- Используем <leader>R (Replace) как основной префикс

-- Главная команда: открыть панель замены
map('n', '<leader>R', '<cmd>lua require("spectre").toggle()<CR>', 
  { noremap = true, silent = true, desc = "Toggle Spectre panel" })

-- Альтернативный вариант (двойное нажатие)
map('n', '<leader>RR', '<cmd>lua require("spectre").toggle()<CR>', 
  { noremap = true, silent = true, desc = "Toggle Spectre panel" })

-- Замена в текущем файле (Spectre)
map('n', '<leader>Rf', '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>', 
  { noremap = true, silent = true, desc = "Replace in current file" })

-- Замена выбранного текста во всем проекте (Spectre)
map('v', '<leader>R', '<esc><cmd>lua require("spectre").open_visual()<CR>', 
  { noremap = true, silent = true, desc = "Replace selected text" })

-- Поиск слова под курсором в проекте (Spectre)
map('n', '<leader>Rw', '<cmd>lua require("spectre").open_visual({select_word=true})<CR>', 
  { noremap = true, silent = true, desc = "Replace word in project" })

-- 📝 Vim стиль - быстрая замена через команды
-- Используем <leader>r (replace) для vim-команд

-- Замена слова под курсором во всем файле
map('n', '<leader>ra', ':%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gc<Left><Left><Left>', 
  { noremap = true, desc = "Replace word in all file" })

-- Замена выделенного текста
map('v', '<leader>rv', '"hy:%s/<C-r>h/<C-r>h/gc<Left><Left><Left>', 
  { noremap = true, desc = "Replace selected text" })

-- Быстрая замена в текущей строке
map('n', '<leader>rl', ':s/\\<<C-r><C-w>\\>/<C-r><C-w>/g<Left><Left>', 
  { noremap = true, desc = "Replace in current line" })

-- Удалить пробелы в конце строк
map('n', '<leader>rt', ':%s/\\s\\+$//g<CR>', 
  { noremap = true, silent = true, desc = "Remove trailing spaces" })

-- ═══════════════════════════════════════════════════════════
-- 📐 WINDOW SPLITS (Управление окнами)
-- ═══════════════════════════════════════════════════════════

-- Создание сплитов
map('n', '<leader>sv', '<cmd>vsplit<CR>', { noremap = true, silent = true, desc = "Split vertically" })
map('n', '<leader>sh', '<cmd>split<CR>', { noremap = true, silent = true, desc = "Split horizontally" })
map('n', '<leader>se', '<C-w>=', { noremap = true, silent = true, desc = "Make splits equal size" })
map('n', '<leader>sx', '<cmd>close<CR>', { noremap = true, silent = true, desc = "Close current split" })

-- Навигация между окнами (Alt + hjkl или Ctrl + hjkl)
map('n', '<C-h>', '<C-w>h', { noremap = true, silent = true, desc = "Move to left split" })
map('n', '<C-j>', '<C-w>j', { noremap = true, silent = true, desc = "Move to bottom split" })
map('n', '<C-k>', '<C-w>k', { noremap = true, silent = true, desc = "Move to top split" })
map('n', '<C-l>', '<C-w>l', { noremap = true, silent = true, desc = "Move to right split" })

-- Изменение размера окон
map('n', '<C-Up>', '<cmd>resize +2<CR>', { noremap = true, silent = true, desc = "Increase window height" })
map('n', '<C-Down>', '<cmd>resize -2<CR>', { noremap = true, silent = true, desc = "Decrease window height" })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { noremap = true, silent = true, desc = "Decrease window width" })
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>', { noremap = true, silent = true, desc = "Increase window width" })

-- Альтернативные маппинги для изменения размера (если Ctrl+стрелки не работают)
map('n', '<leader>w+', '<cmd>resize +5<CR>', { noremap = true, silent = true, desc = "Increase height by 5" })
map('n', '<leader>w-', '<cmd>resize -5<CR>', { noremap = true, silent = true, desc = "Decrease height by 5" })
map('n', '<leader>w>', '<cmd>vertical resize +5<CR>', { noremap = true, silent = true, desc = "Increase width by 5" })
map('n', '<leader>w<', '<cmd>vertical resize -5<CR>', { noremap = true, silent = true, desc = "Decrease width by 5" })

-- Открыть файл в новом сплите
map('n', '<leader>sfv', function()
  vim.cmd('vsplit')
  require('telescope.builtin').find_files()
end, { noremap = true, silent = true, desc = "Find file in vertical split" })

map('n', '<leader>sfh', function()
  vim.cmd('split')
  require('telescope.builtin').find_files()
end, { noremap = true, silent = true, desc = "Find file in horizontal split" })

-- ═══════════════════════════════════════════════════════════
-- 🐛 ДИАГНОСТИКА И ОШИБКИ (LSP Diagnostics)
-- ═══════════════════════════════════════════════════════════

-- Открыть список всех ошибок (Trouble - как Problems в VSCode)
map('n', '<leader>xx', '<cmd>TroubleToggle workspace_diagnostics<CR>', 
  { noremap = true, silent = true, desc = "Toggle diagnostics (all errors)" })

-- Ошибки только в текущем файле
map('n', '<leader>xd', '<cmd>TroubleToggle document_diagnostics<CR>', 
  { noremap = true, silent = true, desc = "Document diagnostics (current file)" })

-- Список ошибок через Telescope (альтернатива)
map('n', '<leader>xe', '<cmd>Telescope diagnostics<CR>', 
  { noremap = true, silent = true, desc = "Diagnostics (Telescope)" })

-- Навигация по ошибкам
map('n', ']d', vim.diagnostic.goto_next, 
  { noremap = true, silent = true, desc = "Go to next diagnostic" })

map('n', '[d', vim.diagnostic.goto_prev, 
  { noremap = true, silent = true, desc = "Go to previous diagnostic" })

-- Показать ошибку под курсором
map('n', '<leader>xf', vim.diagnostic.open_float, 
  { noremap = true, silent = true, desc = "Show diagnostic float" })

-- Показать детали ошибки
map('n', 'gl', vim.diagnostic.open_float, 
  { noremap = true, silent = true, desc = "Show line diagnostics" })

-- Список всех ошибок в Quickfix
map('n', '<leader>xq', vim.diagnostic.setqflist, 
  { noremap = true, silent = true, desc = "Send diagnostics to quickfix" })

-- Дополнительные команды Trouble
map('n', '<leader>xl', '<cmd>TroubleToggle loclist<CR>', 
  { noremap = true, silent = true, desc = "Location list" })

map('n', '<leader>xr', '<cmd>TroubleToggle lsp_references<CR>', 
  { noremap = true, silent = true, desc = "LSP references" })

-- ═══════════════════════════════════════════════════════════
-- 📖 LSP НАВИГАЦИЯ (Go to Definition/Implementation)
-- Go to Definition (переход к определению)
map('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Go to definition" })

-- Go to Implementation (переход к реализации интерфейса!)
map('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Go to implementation" })

-- Go to Type Definition
map('n', 'gt', '<cmd>lua vim.lsp.buf.type_definition()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Go to type definition" })

-- Go to References (все места где используется)
map('n', 'gr', '<cmd>Telescope lsp_references<CR>', 
  { noremap = true, silent = true, desc = "LSP: Find references" })

-- Declaration (объявление)
map('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Go to declaration" })

-- Peek Definition (посмотреть определение в floating window)
map('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Hover documentation" })

-- Signature Help (показать сигнатуру функции)
map('n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Signature help" })

-- Rename (переименовать символ везде)
map('n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Rename symbol" })

-- Code Action (быстрые исправления)
map('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', 
  { noremap = true, silent = true, desc = "LSP: Code actions" })

-- Format (форматирование)
map('n', '<leader>fm', '<cmd>lua vim.lsp.buf.format({ async = true })<CR>', 
  { noremap = true, silent = true, desc = "LSP: Format file" })

-- Workspace symbols
map('n', '<leader>fs', '<cmd>Telescope lsp_dynamic_workspace_symbols<CR>', 
  { noremap = true, silent = true, desc = "LSP: Find symbols in workspace" })

-- Document symbols
map('n', '<leader>fd', '<cmd>Telescope lsp_document_symbols<CR>', 
  { noremap = true, silent = true, desc = "LSP: Find symbols in document" })

-- 🔧 GIT (Gitsigns)
-- ═══════════════════════════════════════════════════════════

-- Git Blame
map('n', '<leader>gb', '<cmd>Gitsigns toggle_current_line_blame<CR>', { noremap = true, silent = true, desc = "Toggle git blame line" })
map('n', '<leader>gB', '<cmd>Gitsigns blame_line<CR>', { noremap = true, silent = true, desc = "Show full git blame" })

-- Git hunks (изменения)
map('n', '<leader>gp', '<cmd>Gitsigns preview_hunk<CR>', { noremap = true, silent = true, desc = "Preview hunk" })
map('n', '<leader>gr', '<cmd>Gitsigns reset_hunk<CR>', { noremap = true, silent = true, desc = "Reset hunk" })
map('n', '<leader>gs', '<cmd>Gitsigns stage_hunk<CR>', { noremap = true, silent = true, desc = "Stage hunk" })
map('n', '<leader>gu', '<cmd>Gitsigns undo_stage_hunk<CR>', { noremap = true, silent = true, desc = "Undo stage hunk" })

-- Навигация по изменениям
map('n', ']c', '<cmd>Gitsigns next_hunk<CR>', { noremap = true, silent = true, desc = "Next git hunk" })
map('n', '[c', '<cmd>Gitsigns prev_hunk<CR>', { noremap = true, silent = true, desc = "Previous git hunk" })

-- Git diff
map('n', '<leader>gd', '<cmd>Gitsigns diffthis<CR>', { noremap = true, silent = true, desc = "Git diff this file" })
map('n', '<leader>gv', '<cmd>DiffviewOpen<CR>', { noremap = true, silent = true, desc = "Open Diffview (all changes)" })
map('n', '<leader>gc', '<cmd>DiffviewClose<CR>', { noremap = true, silent = true, desc = "Close Diffview" })
map('n', '<leader>gh', '<cmd>DiffviewFileHistory %<CR>', { noremap = true, silent = true, desc = "File history" })
map('n', '<leader>gH', '<cmd>DiffviewFileHistory<CR>', { noremap = true, silent = true, desc = "Project history" })

-- Git status (через Telescope)
map('n', '<leader>gt', '<cmd>Telescope git_status<CR>', { noremap = true, silent = true, desc = "Git status (Telescope)" })
map('n', '<leader>gf', '<cmd>Telescope git_files<CR>', { noremap = true, silent = true, desc = "Git files" })
map('n', '<leader>gC', '<cmd>Telescope git_commits<CR>', { noremap = true, silent = true, desc = "Git commits (all)" })
map('n', '<leader>gL', '<cmd>Telescope git_bcommits<CR>', { noremap = true, silent = true, desc = "Git commits (current buffer)" })

-- Дополнительные команды для истории
map('n', '<leader>gl', function()
  vim.cmd('DiffviewFileHistory --range=HEAD~10..HEAD %')
end, { noremap = true, silent = true, desc = "Last 10 commits of file" })

map('n', '<leader>ga', function()
  local author = vim.fn.input("Author name: ")
  if author ~= "" then
    vim.cmd('DiffviewFileHistory --author=' .. author .. ' %')
  end
end, { noremap = true, silent = true, desc = "File history by author" })

-- Дополнительные Diffview команды
map('n', '<leader>gS', '<cmd>DiffviewOpen --staged<CR>', { noremap = true, silent = true, desc = "Show staged changes" })
map('n', '<leader>gm', '<cmd>DiffviewOpen origin/main...HEAD<CR>', { noremap = true, silent = true, desc = "Diff with main" })

-- ═══════════════════════════════════════════════════════════
-- 🐛 DAP (Отладка)
-- ═══════════════════════════════════════════════════════════

map('n', '<F5>', ":lua require'dap'.continue()<CR>", { noremap = true })
map('n', '<F10>', ":lua require'dap'.step_over()<CR>", { noremap = true })
map('n', '<F11>', ":lua require'dap'.step_into()<CR>", { noremap = true })
map('n', '<F12>', ":lua require'dap'.step_out()<CR>", { noremap = true })
map('n', '<F9>', ":lua require'dap'.toggle_breakpoint()<CR>", { noremap = true })

-- Neotest mappings
map('n', '<leader>tt', function()
  -- Принудительное сканирование перед запуском
  local neotest = require('neotest')
  vim.notify("Running nearest test...", vim.log.levels.INFO)
  neotest.run.run()
end, { noremap = true, silent = false, desc = "Run nearest test" })

map('n', '<leader>tf', function()
  local neotest = require('neotest')
  local file = vim.fn.expand('%:p')
  vim.notify("Running all tests in file: " .. vim.fn.expand('%:t'), vim.log.levels.INFO)
  neotest.run.run(file)
end, { noremap = true, silent = false, desc = "Run tests in file" })

map('n', '<leader>ta', function()
  local neotest = require('neotest')
  vim.notify("Running all tests in project...", vim.log.levels.INFO)
  neotest.run.run(vim.fn.getcwd())
end, { noremap = true, silent = false, desc = "Run all tests" })

map('n', '<leader>ts', function() 
  require('neotest').summary.toggle() 
end, { noremap = true, silent = true, desc = "Toggle test summary" })

map('n', '<leader>to', function() 
  require('neotest').output.open({ enter = true }) 
end, { noremap = true, silent = true, desc = "Show test output" })

map('n', '<leader>tp', function() 
  require('neotest').output_panel.toggle() 
end, { noremap = true, silent = true, desc = "Toggle output panel" })

map('n', '<leader>td', function()
  require('configs.neotest-helper').safe_debug_test()
end, { noremap = true, silent = true, desc = "Debug nearest test (safe)" })

-- Добавляем команду для принудительного обновления
map('n', '<leader>tr', function()
  vim.notify("Rescanning tests...", vim.log.levels.INFO)
  vim.cmd('edit!')
  vim.defer_fn(function()
    require('configs.neotest-helper').show_tests()
  end, 200)
end, { noremap = true, silent = true, desc = "Rescan and show tests" })

-- Показать список тестов в файле
map('n', '<leader>tl', function()
  require('configs.neotest-helper').show_tests()
end, { noremap = true, silent = true, desc = "List tests in file" })

-- Запустить go test напрямую (обход neotest)
map('n', '<leader>tg', function()
  require('configs.neotest-helper').run_go_test_directly()
end, { noremap = true, silent = true, desc = "Run go test directly (current test)" })

-- Запустить все тесты в текущем пакете (директории)
map('n', '<leader>tG', function()
  require('configs.neotest-helper').run_package_tests_directly()
end, { noremap = true, silent = true, desc = "Run all tests in package" })

-- Запустить все тесты во всем проекте (./...)
map('n', '<leader>tA', function()
  require('configs.neotest-helper').run_all_tests_directly()
end, { noremap = true, silent = true, desc = "Run all tests in project (./...)" })

map('n', '<leader>ti', function() 
  require('configs.neotest-debug').debug_info() 
end, { noremap = true, silent = true, desc = "Neotest debug info" })

-- Полная диагностика с тестовым скриптом
map('n', '<leader>tD', function()
  vim.cmd('luafile ' .. vim.fn.stdpath('config') .. '/test_neotest.lua')
end, { noremap = true, silent = true, desc = "Full neotest diagnostic" })

-- Шпаргалка по поиску и замене
map('n', '<leader>rh', function()
  local help_text = [[
╔═══════════════════════════════════════════════════════════╗
║           🔄 ПОИСК И ЗАМЕНА В NVIM                        ║
╚═══════════════════════════════════════════════════════════╝

🎨 VSCODE СТИЛЬ (Spectre - визуальная панель):
  <leader>R   - Открыть панель замены (главная) ★
  <leader>RR  - Открыть панель (двойное нажатие)
  <leader>Rf  - Заменить в текущем файле
  <leader>Rw  - Заменить слово под курсором в проекте
  <leader>R   - Заменить выделенный текст (Visual mode)
  
  В панели Spectre:
    Tab/Enter   - Перейти к полям ввода
    dd          - Включить/исключить строку
    <leader>R   - Заменить все (в панели!)
    <leader>rc  - Заменить текущую строку
    ti          - Переключить учет регистра
    q           - Закрыть

⚡ VIM СТИЛЬ (быстрые команды):
  <leader>ra  - Заменить слово во всем файле (all)
  <leader>rl  - Заменить слово в текущей строке (line)
  <leader>rv  - Заменить выделенный текст (visual)
  <leader>rt  - Удалить пробелы в конце (trailing)

📝 КОМАНДЫ ЗАМЕНЫ:
  :s/old/new/       - Первое в строке
  :s/old/new/g      - Все в строке
  :%s/old/new/g     - Все в файле ★
  :%s/old/new/gc    - Все в файле с подтверждением ★
  :10,20s/old/new/g - В строках 10-20

🎯 ПОДТВЕРЖДЕНИЕ ЗАМЕНЫ (с флагом c):
  y - Yes (заменить)
  n - No (пропустить)
  a - All (заменить все оставшиеся)
  q - Quit (выйти)
  l - Last (заменить и выйти)

🔍 СПЕЦИАЛЬНЫЕ СИМВОЛЫ:
  \<word\>    - Только целое слово
  \d          - Цифра
  \s          - Пробел/таб
  \+          - Один или больше
  ^           - Начало строки
  $           - Конец строки
  .           - Любой символ

💡 ПРИМЕРЫ (VSCode стиль):
  
  1. Заменить "userName" на "userId" в проекте:
     <leader>R    → открыть Spectre
     userName     → ввести в Search
     userId       → ввести в Replace
     <leader>R    → заменить все (в панели!)
     
  2. Заменить выделенное слово:
     V (выделить)
     <leader>R    → откроет Spectre с этим словом
     Введите замену
     <leader>R    → заменить
     
  3. Заменить только в текущем файле:
     <leader>Rf   → откроет Spectre для файла
     Введите замену
     <leader>R    → заменить
     
  4. Быстрая замена слова под курсором:
     <leader>Rw   → откроет Spectre со словом
     Введите замену
     <leader>R    → заменить во всем проекте

💡 ПРИМЕРЫ (Vim стиль):
  
  1. Быстрая замена слова под курсором:
     <leader>ra   → откроет команду замены
     Введите замену и Enter
     
  2. Классическая замена везде:
     :%s/foo/bar/g
     
  3. С подтверждением:
     :%s/foo/bar/gc
     
  4. Vim way (интерактивно):
     /старое      → найти
     cgn новое    → заменить
     .            → повторить замену

📋 ПОЛЕЗНЫЕ ЗАМЕНЫ:
  :%s/\s\+$//g           - Удалить пробелы в конце
  :%s/\n\n\n/\r\r/g      - Двойные пустые строки → одинарные
  :%s/\d\+/NUMBER/g      - Числа → "NUMBER"
  :%g/^$/d               - Удалить все пустые строки

═══════════════════════════════════════════════════════════
Показать: <leader>lh (LSP) | <leader>gg (Git) | <leader>ws (Окна) | <leader>rh (Replace)
  ]]
  vim.notify(help_text, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show search/replace cheatsheet" })

-- Показать шпаргалку по neotest
map('n', '<leader>th', function()
  local help_text = [[
╔═══════════════════════════════════════════════════════════╗
║              📚 NEOTEST ШПАРГАЛКА                         ║
╚═══════════════════════════════════════════════════════════╝

🎯 NEOTEST (работает если дерево построено):
  <leader>tt  - Запустить тест под курсором
  <leader>tf  - Запустить все тесты в файле
  <leader>ta  - Запустить все тесты в проекте
  
📊 ПРОСМОТР РЕЗУЛЬТАТОВ:
  <leader>ts  - Дерево тестов (summary)
  <leader>to  - Вывод последнего теста
  <leader>tp  - Панель вывода (toggle)
  
🔧 ОТЛАДКА И ДИАГНОСТИКА:
  <leader>td  - Безопасная отладка (с проверкой дерева)
  <leader>ti  - Полная диагностика
  <leader>tD  - Расширенная диагностика
  <leader>tr  - Пересканировать тесты
  <leader>tl  - Показать список тестов
  
🚀 ПРЯМОЙ GO TEST (РЕКОМЕНДУЕТСЯ!):
  <leader>tg  - Запустить тест под курсором
  <leader>tG  - Запустить все тесты в пакете (текущая папка)
  <leader>tA  - Запустить ВСЕ тесты в проекте (./...)
  
💡 ЕСЛИ "NO TREE TEST FOUND" или "no Go files":
  → Используйте прямой go test:
  <leader>tg  - для теста под курсором
  <leader>tG  - для всех тестов в пакете
  <leader>tA  - для всех тестов в проекте
  
📝 ПРИМЕЧАНИЯ:
  • Прямой go test ВСЕГДА работает
  • Тесты запускаются в директории файла
  • <leader>tA использует ./... для всех подкаталогов

═══════════════════════════════════════════════════════════
Команды: :NeotestDiag | :NeotestReload
  ]]
  vim.notify(help_text, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show neotest cheatsheet" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- ═══════════════════════════════════════════════════════════
-- 📚 ШПАРГАЛКИ (Cheatsheets)
-- ═══════════════════════════════════════════════════════════

-- Шпаргалка по ошибкам и диагностике
map('n', '<leader>xH', function()
  local help_text = [[
╔═══════════════════════════════════════════════════════════╗
║         🐛 ПРОСМОТР ОШИБОК И ДИАГНОСТИКИ                  ║
╚═══════════════════════════════════════════════════════════╝

📋 СПИСОК ВСЕХ ОШИБОК (как Problems в VSCode):
  <leader>xx  - Все ошибки в проекте (Trouble) ★
  <leader>xd  - Ошибки в текущем файле
  <leader>xe  - Все ошибки (Telescope)
  <leader>xq  - Отправить в Quickfix

🧭 НАВИГАЦИЯ ПО ОШИБКАМ:
  ]d          - Следующая ошибка
  [d          - Предыдущая ошибка
  <leader>xf  - Показать ошибку в float окне
  gl          - Показать ошибку под курсором (быстро)
  
📊 В TROUBLE ПАНЕЛИ:
  j/k         - Вверх/вниз по списку
  Enter       - Перейти к ошибке
  o           - Перейти и закрыть панель
  Ctrl+v      - Открыть в вертикальном сплите
  Ctrl+x      - Открыть в горизонтальном сплите
  q           - Закрыть панель
  r           - Обновить список
  m           - Переключить режим просмотра
  P           - Переключить preview
  
🔍 ДОПОЛНИТЕЛЬНО:
  <leader>xl  - Location list
  <leader>xr  - LSP references (где используется)

💡 ТИПИЧНЫЕ СЦЕНАРИИ:
  
  1. Посмотреть все ошибки в проекте:
     <leader>xx   → откроет Trouble
     j/k          → навигация
     Enter        → перейти к ошибке
     
  2. Быстро пройтись по ошибкам:
     ]d           → следующая ошибка
     gl           → посмотреть детали под курсором
     
  3. Исправить все ошибки в файле:
     <leader>xd   → список ошибок файла
     Enter        → перейти к первой
     ]d           → следующая
     
  4. Найти где используется функция:
     <leader>xr   → все места использования

📝 ТИПЫ ОШИБОК:
   - Error (ошибка)
   - Warning (предупреждение)
   - Hint (подсказка)
   - Information (информация)

═══════════════════════════════════════════════════════════
Показать шпаргалки:
  <leader>lh - LSP | <leader>gg - Git | <leader>ws - Окна | <leader>xH - Ошибки
  ]]
  vim.notify(help_text, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show diagnostics cheatsheet" })

-- Шпаргалка по LSP
map('n', '<leader>lh', function()
  local lsp_help = [[
╔═══════════════════════════════════════════════════════════╗
║              📖 LSP НАВИГАЦИЯ (Go/TypeScript)             ║
╚═══════════════════════════════════════════════════════════╝

🎯 НАВИГАЦИЯ ПО КОДУ:
  gd          - Go to Definition (перейти к определению) ★
  gi          - Go to Implementation (реализация интерфейса!) ★★
  gt          - Go to Type definition (тип)
  gD          - Go to Declaration (объявление)
  gr          - Find References (все использования) [Telescope]
  
  K           - Hover (документация под курсором)
  Ctrl+k      - Signature Help (параметры функции)

⚡ БЫСТРЫЕ ДЕЙСТВИЯ:
  <leader>rn  - Rename (переименовать символ везде)
  <leader>ca  - Code Actions (быстрые исправления) ★
  <leader>fm  - Format (отформатировать файл)

🔍 ПОИСК:
  <leader>fs  - Find symbols in Workspace (поиск по проекту)
  <leader>fd  - Find symbols in Document (поиск в файле)

📊 ДИАГНОСТИКА:
  ]d / [d     - Next/Previous diagnostic (ошибки)
  <leader>xx  - Show all diagnostics (все ошибки)

═══════════════════════════════════════════════════════════

💡 ПРИМЕР ИСПОЛЬЗОВАНИЯ:

1. Навести курсор на интерфейс
2. Нажать: gi
3. → Откроются все реализации!

Для Go: gd/gi работают через gopls LSP сервер
  ]]
  
  vim.notify(lsp_help, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show LSP help" })

-- Шпаргалка по git
map('n', '<leader>gg', function()
  local help_text = [[
╔═══════════════════════════════════════════════════════════╗
║              🔧 GIT КОМАНДЫ В NVIM                        ║
╚═══════════════════════════════════════════════════════════╝

📝 GIT BLAME:
  <leader>gb  - Вкл/Выкл blame в текущей строке ★
  <leader>gB  - Показать полный blame всплывающим окном

📋 ПРОСМОТР ВСЕХ ИЗМЕНЕНИЙ:
  <leader>gv  - Все незакоммиченные изменения (Diffview) ★
  <leader>gt  - Git status список (Telescope) ★
  <leader>gS  - Только staged изменения
  <leader>gc  - Закрыть Diffview
  
📊 GIT HUNKS (Изменения в файле):
  <leader>gp  - Предпросмотр изменений (preview hunk)
  <leader>gs  - Добавить изменение в stage
  <leader>gr  - Отменить изменение (reset hunk)
  <leader>gu  - Убрать из stage
  
🧭 НАВИГАЦИЯ ПО ИЗМЕНЕНИЯМ:
  ]c          - Следующее изменение (next hunk)
  [c          - Предыдущее изменение (prev hunk)
  
📈 DIFF & HISTORY:
  <leader>gd  - Diff текущего файла
  <leader>gh  - История текущего файла (все коммиты) ★
  <leader>gl  - Последние 10 коммитов файла
  <leader>ga  - История файла от конкретного автора
  <leader>gH  - История всего проекта
  <leader>gm  - Сравнить с main/master
  
🔍 ПОИСК (Telescope):
  <leader>gf  - Найти git файлы
  <leader>gC  - Список всех коммитов проекта
  <leader>gL  - Список коммитов текущего файла
  
  В Telescope коммитов:
    Enter     - Открыть diff коммита
    Ctrl+v    - Открыть в вертикальном сплите
  
💡 ТИПИЧНЫЕ СЦЕНАРИИ:
  
  1. Посмотреть ВСЕ незакоммиченные изменения:
     <leader>gv  → откроет Diffview
     Tab         → переключаться между файлами
     <leader>gc  → закрыть
     
  2. Быстрый список изменений:
     <leader>gt  → список файлов в Telescope
     Enter       → открыть файл
     
  3. Просмотреть только staged:
     <leader>gS  → что уже в stage
     
  4. Сравнить с main веткой:
     <leader>gm  → увидеть все отличия от main
     
  5. Посмотреть историю файла:
     <leader>gh  → вся история файла
     j/k         → перемещаться по коммитам
     Enter       → посмотреть изменения
     y           → скопировать хеш коммита
     
  6. Найти кто изменял файл:
     <leader>ga  → ввести имя автора
     
  7. Быстрый поиск в коммитах:
     <leader>gL  → коммиты текущего файла (Telescope)
     <leader>gC  → все коммиты проекта (Telescope)

📝 В DIFFVIEW HISTORY (История файла):
  
  Навигация:
    j/k         - Вверх/вниз по коммитам
    Enter       - Посмотреть изменения в коммите
    Tab         - Переключаться между файлами
    ]c / [c     - Следующее/предыдущее изменение
    
  Информация:
    y           - Копировать хеш коммита
    L           - Показать детали коммита
    g?          - Показать все команды
    q           - Закрыть

📝 ОТКАТ ИЗМЕНЕНИЙ В DIFFVIEW:
  
  В панели файлов (слева):
    X           - Откатить ВЕСЬ файл ⭐
    -           - Stage/unstage файл
    
  В diff окне (справа):
    X           - Откатить текущее изменение (hunk) ⭐
    <leader>gr  - Откатить изменение (альтернатива)
    <leader>gR  - Откатить ВСЕ изменения в файле
  
  Навигация:
    Tab/Shift+Tab - Переключаться между файлами
    ]c / [c       - Следующее/предыдущее изменение
    j/k           - Вверх/вниз по списку файлов
    
  Другое:
    -           - Stage/unstage выбранный файл
    S           - Stage все файлы
    U           - Unstage все файлы
    g?          - Показать все команды
    q           - Закрыть

═══════════════════════════════════════════════════════════
Показать: <leader>gg | Окна: <leader>ws | Тесты: <leader>th
  ]]
  vim.notify(help_text, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show git cheatsheet" })

-- Шпаргалка по сплитам
map('n', '<leader>ws', function()
  local help_text = [[
╔═══════════════════════════════════════════════════════════╗
║           📐 РАБОТА СО СПЛИТАМИ В NVIM                    ║
╚═══════════════════════════════════════════════════════════╝

🎨 ТЕМЫ:
  <leader>cs  - Выбрать тему/colorscheme ★
  <leader>tc  - Выбрать тему (theme chooser)

📊 НУМЕРАЦИЯ СТРОК:
  <leader>ne  - Включить нумерацию (если не показывается) ★
  <leader>nr  - Переключить: относительная ⇄ абсолютная
  <leader>nn  - Включить/выключить нумерацию совсем
  
  Прыжки с относительной нумерацией:
    15k       - На 15 строк вверх
    15j       - На 15 строк вниз
    8k zz     - На 8 вверх и центрировать экран

🌲 FILE EXPLORER (nvim-tree):
  Ctrl+n      - Показать/Скрыть explorer (toggle) ★
  <leader>e   - Фокус на explorer
  
  Внутри explorer:
    Enter     - Открыть файл/папку
    a         - Создать новый файл
    d         - Удалить файл
    r         - Переименовать
    x         - Вырезать
    c         - Копировать
    p         - Вставить
    y         - Копировать имя файла
    g?        - Показать все команды

🎯 СОЗДАНИЕ СПЛИТОВ:
  <leader>sv  - Вертикальный сплит (слева-справа) |
  <leader>sh  - Горизонтальный сплит (верх-низ)  —
  <leader>sx  - Закрыть текущий сплит
  <leader>se  - Выровнять размеры всех сплитов
  
🧭 НАВИГАЦИЯ МЕЖДУ ОКНАМИ:
  Ctrl+h      - Перейти влево   ←
  Ctrl+j      - Перейти вниз    ↓
  Ctrl+k      - Перейти вверх   ↑
  Ctrl+l      - Перейти вправо  →
  
📏 ИЗМЕНЕНИЕ РАЗМЕРА (Стрелки):
  Ctrl+Up     - Увеличить высоту
  Ctrl+Down   - Уменьшить высоту
  Ctrl+Left   - Уменьшить ширину
  Ctrl+Right  - Увеличить ширину
  
📏 ИЗМЕНЕНИЕ РАЗМЕРА (Альтернатива):
  <leader>w+  - Увеличить высоту на 5
  <leader>w-  - Уменьшить высоту на 5
  <leader>w>  - Увеличить ширину на 5
  <leader>w<  - Уменьшить ширину на 5
  
📂 ОТКРЫТЬ ФАЙЛ В СПЛИТЕ:
  <leader>sfv - Найти файл в вертикальном сплите
  <leader>sfh - Найти файл в горизонтальном сплите
  
💡 ПОЛЕЗНЫЕ КОМАНДЫ:
  :split filename     - Открыть файл в горизонтальном сплите
  :vsplit filename    - Открыть файл в вертикальном сплите
  :only или Ctrl+w o  - Закрыть все, кроме текущего
  Ctrl+w w            - Переключиться на следующее окно
  Ctrl+w r            - Поменять окна местами
  Ctrl+w x            - Обменять с соседним окном
  Ctrl+w H/J/K/L      - Переместить окно в сторону
  
📝 ТИПИЧНЫЕ СЦЕНАРИИ:
  
  1. Редактировать два файла рядом:
     <leader>sv         → создать вертикальный сплит
     <leader>ff         → найти файл
     
  2. Смотреть тесты и код одновременно:
     <leader>sh         → горизонтальный сплит
     открыть _test.go   → в одном окне тесты
     Ctrl+k             → переключиться на код
     
  3. Три колонки:
     <leader>sv         → первый сплит
     Ctrl+l             → в правое окно
     <leader>sv         → второй сплит

═══════════════════════════════════════════════════════════
Показать: <leader>ws | Neotest: <leader>th
  ]]
  vim.notify(help_text, vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Show window/split cheatsheet" })
