require "nvchad.options"
vim.g.lazyvim_php_lsp = "intelephense"

-- ═══════════════════════════════════════════════════════════
-- 📊 НАСТРОЙКИ НУМЕРАЦИИ СТРОК
-- ═══════════════════════════════════════════════════════════

-- Применяем настройки через vim.schedule чтобы они загрузились после NvChad
vim.schedule(function()
  local opt = vim.opt

  -- Относительная нумерация строк
  opt.number = true           -- Показывать номер текущей строки
  opt.relativenumber = true   -- Относительные номера для остальных строк

  -- Дополнительные полезные настройки
  opt.numberwidth = 2         -- Ширина колонки с номерами (минимум 2)
  opt.signcolumn = "yes"      -- Всегда показывать колонку для знаков (git, LSP и т.д.)

  -- Подсветка текущей строки
  opt.cursorline = true       -- Подсвечивать текущую строку
  opt.cursorlineopt = 'number' -- Подсвечивать только номер строки (или 'both' для всей строки)
end)

vim.o.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = vim.api.nvim_create_augroup("AutoReload", { clear = true }),
  callback = function()
    if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
      vim.cmd "checktime"
    end
  end,
})
