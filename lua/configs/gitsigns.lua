-- Конфигурация Gitsigns для работы с Git
return {
  signs = {
    add          = { text = '│' },
    change       = { text = '│' },
    delete       = { text = '_' },
    topdelete    = { text = '‾' },
    changedelete = { text = '~' },
    untracked    = { text = '┆' },
  },
  signcolumn = true,  -- Показывать знаки в колонке слева
  numhl      = false, -- Подсвечивать номера строк
  linehl     = false, -- Подсвечивать всю строку
  word_diff  = false, -- Показывать изменения на уровне слов
  watch_gitdir = {
    follow_files = true
  },
  attach_to_untracked = true,
  
  -- Настройки Git Blame
  current_line_blame = false, -- По умолчанию выключен (включается через <leader>gb)
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
    delay = 500, -- Задержка в мс перед показом blame
    ignore_whitespace = false,
  },
  current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
  
  -- Обновление знаков
  sign_priority = 6,
  update_debounce = 100,
  status_formatter = nil, -- Use default
  max_file_length = 40000, -- Отключить для больших файлов
  
  preview_config = {
    -- Настройки всплывающего окна для preview
    border = 'rounded',
    style = 'minimal',
    relative = 'cursor',
    row = 0,
    col = 1
  },
}

