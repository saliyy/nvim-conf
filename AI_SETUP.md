# 🤖 Настройка AI в Neovim (как Cursor)

## 📋 Установлено:

1. **Avante.nvim** - AI чат и редактирование кода (как Cursor AI)
2. **Copilot.lua** - Автодополнение кода (как GitHub Copilot)

## 🔑 Настройка API ключей

### Вариант 1: Claude (Anthropic) - Рекомендуется ⭐

1. Получите API ключ: https://console.anthropic.com/
2. Добавьте в shell конфигурацию (`~/.zshrc` или `~/.bashrc`):

```bash
export ANTHROPIC_API_KEY="your-api-key-here"
```

3. Перезапустите терминал:
```bash
source ~/.zshrc
```

### Вариант 2: OpenAI (ChatGPT)

1. Получите API ключ: https://platform.openai.com/api-keys
2. Добавьте в shell конфигурацию:

```bash
export OPENAI_API_KEY="your-api-key-here"
```

3. Измените провайдера в `lua/plugins/init.lua`:
```lua
opts = {
  provider = "openai",  -- вместо "claude"
  -- ...
}
```

### Вариант 3: GitHub Copilot (Бесплатно с подпиской)

1. Установите: `:Copilot auth`
2. Следуйте инструкциям для авторизации

## 🚀 Быстрый старт

### 1. Установка плагинов:

```vim
:Lazy sync
```

Подождите пока установятся все плагины.

### 2. Перезапустите Neovim

### 3. Проверьте работу:

**Copilot (автодополнение):**
- Начните печатать код
- Появятся серые предложения
- `Alt+L` - принять предложение
- `Alt+]` - следующее предложение

**Avante (AI чат):**
```vim
<leader>aa    " Открыть AI чат
```

## ⌨️ Горячие клавиши

### AI Чат (Avante):

| Команда | Действие |
|---------|----------|
| `<leader>aa` | Открыть AI чат ⭐ |
| `<leader>at` | Показать/скрыть AI панель |
| `<leader>ae` | Объяснить код |
| `<leader>af` | Найти баги |
| `<leader>ao` | Оптимизировать код |
| `<leader>ad` | Добавить документацию |

### Автодополнение (Copilot):

| Команда | Действие |
|---------|----------|
| `Alt+L` | Принять предложение |
| `Alt+]` | Следующее предложение |
| `Alt+[` | Предыдущее предложение |
| `Ctrl+]` | Отклонить предложение |

## 💡 Примеры использования

### Пример 1: Объяснить код
```vim
" 1. Выделите код в Visual mode (V)
" 2. Нажмите <leader>aa
" 3. Введите: "Explain this code"
" 4. Enter
```

### Пример 2: Исправить баги
```vim
" 1. Откройте файл с кодом
" 2. <leader>af (найти баги)
" 3. AI проанализирует и предложит исправления
```

### Пример 3: Рефакторинг
```vim
" 1. Выделите функцию
" 2. <leader>aa
" 3. "Refactor this function to be more readable"
```

### Пример 4: Генерация тестов
```vim
" 1. Поставьте курсор на функцию
" 2. <leader>aa
" 3. "Generate unit tests for this function"
```

## 🎯 В AI панели (Avante):

- Печатайте свой вопрос/запрос
- `Enter` - отправить
- AI ответит с предложениями изменений
- `co` - принять изменения (ours)
- `ct` - принять изменения AI (theirs)
- `]]` - следующее изменение
- `[[` - предыдущее изменение

## 🔧 Troubleshooting

### Проблема: "API key not found"

**Решение:**
```bash
# Проверьте переменную окружения
echo $ANTHROPIC_API_KEY
# или
echo $OPENAI_API_KEY

# Если пустая, добавьте в ~/.zshrc:
export ANTHROPIC_API_KEY="your-key"
```

### Проблема: Copilot не работает

**Решение:**
```vim
:Copilot status
:Copilot auth
```

### Проблема: Avante не открывается

**Решение:**
```vim
:Lazy build avante.nvim
```

## 📚 Дополнительные ресурсы

- Avante.nvim: https://github.com/yetone/avante.nvim
- Copilot.lua: https://github.com/zbirenbaum/copilot.lua
- Claude API: https://docs.anthropic.com/
- OpenAI API: https://platform.openai.com/docs

## 💰 Стоимость

- **Copilot**: $10/месяц (или бесплатно для студентов)
- **Claude API**: Pay-as-you-go (~$3-15 на практику)
- **OpenAI API**: Pay-as-you-go (~$5-20 на практику)

---

**Совет**: Начните с GitHub Copilot - он проще в настройке и работает из коробки!

