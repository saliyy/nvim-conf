-- Загружаем стандартные настройки, т.е. lua_lsp
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require "nvchad.configs.lspconfig"

-- Общие настройки для всех LSP серверов
local default_config = {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
}

-- Список серверов с настройками по умолчанию
local servers = { "html", "cssls", "gopls" }

-- Настройка серверов через новый API vim.lsp.config
for _, server_name in ipairs(servers) do
  vim.lsp.config(server_name, default_config)
end

-- TypeScript
vim.lsp.config("ts_ls", default_config)

-- C/C++ (clangd)
-- on_attach не переопределяем: дефолтный из nvim-lspconfig создаёт :LspClangdSwitchSourceHeader,
-- а маппинги NvChad и так вешаются через LspAttach в defaults()
vim.lsp.config("clangd", {
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders=1",
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "clangd" then
      vim.keymap.set("n", "<leader>o", "<cmd>LspClangdSwitchSourceHeader<CR>",
        { buffer = args.buf, desc = "C++ switch source/header" })
    end
  end,
})

-- Intelephense с дополнительными настройками
vim.lsp.config("intelephense", vim.tbl_deep_extend("force", default_config, {
  settings = {
    intelephense = {
      files = {
        maxSize = 5000000, -- Устанавливаем максимальный размер файла
      },
    },
  },
}))

-- C# (csharp-ls, установлен через `dotnet tool install -g csharp-ls`)
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand "~/.dotnet/tools"
vim.lsp.config("csharp_ls", default_config)

-- Включаем LSP для соответствующих типов файлов
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "html", "css", "go", "php", "typescript", "javascript", "typescriptreact", "javascriptreact", "c", "cpp", "objc", "objcpp", "cs" },
  callback = function(args)
    local filetype_to_server = {
      html = "html",
      css = "cssls",
      go = "gopls",
      php = "intelephense",
      typescript = "ts_ls",
      javascript = "ts_ls",
      typescriptreact = "ts_ls",
      javascriptreact = "ts_ls",
      c = "clangd",
      cpp = "clangd",
      objc = "clangd",
      objcpp = "clangd",
      cs = "csharp_ls",
    }
    
    local server = filetype_to_server[vim.bo[args.buf].filetype]
    if server then
      vim.lsp.enable(server)
    end
  end,
})
