return {
  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', -- Format on save enabled
    opts = require "configs.conform",
  },
  {
    "dinhhuy258/git.nvim",
    lazy = false,
    opts = {}
  },
  -- Список ошибок и диагностики (как Problems в VSCode)
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    opts = {
      position = "bottom",
      height = 10,
      width = 50,
      icons = true,
      mode = "workspace_diagnostics",
      fold_open = "",
      fold_closed = "",
      group = true,
      padding = true,
      action_keys = {
        close = "q",
        cancel = "<esc>",
        refresh = "r",
        jump = {"<cr>", "<tab>"},
        open_split = { "<c-x>" },
        open_vsplit = { "<c-v>" },
        open_tab = { "<c-t>" },
        jump_close = {"o"},
        toggle_mode = "m",
        toggle_preview = "P",
        hover = "K",
        preview = "p",
        close_folds = {"zM", "zm"},
        open_folds = {"zR", "zr"},
        toggle_fold = {"zA", "za"},
        previous = "k",
        next = "j"
      },
      indent_lines = true,
      auto_open = false,
      auto_close = false,
      auto_preview = true,
      auto_fold = false,
      auto_jump = {"lsp_definitions"},
      signs = {
        error = "",
        warning = "",
        hint = "",
        information = "",
        other = "﫠"
      },
      use_diagnostic_signs = false
    },
  },
  
  -- Поиск и замена в стиле VSCode
  {
    "nvim-pack/nvim-spectre",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    lazy = false,
    config = function()
      require("spectre").setup({
        color_devicons = true,
        open_cmd = 'vnew',
        live_update = false,
        line_sep_start = '┌-----------------------------------------',
        result_padding = '¦  ',
        line_sep       = '└-----------------------------------------',
        highlight = {
          ui = "String",
          search = "DiffChange",
          replace = "DiffDelete"
        },
        mapping = {
          ['toggle_line'] = {
            map = "dd",
            cmd = "<cmd>lua require('spectre').toggle_line()<CR>",
            desc = "toggle current item"
          },
          ['enter_file'] = {
            map = "<cr>",
            cmd = "<cmd>lua require('spectre').open_file_search()<CR>",
            desc = "goto current file"
          },
          ['send_to_qf'] = {
            map = "<leader>q",
            cmd = "<cmd>lua require('spectre').send_to_qf()<CR>",
            desc = "send all item to quickfix"
          },
          ['replace_cmd'] = {
            map = "<leader>c",
            cmd = "<cmd>lua require('spectre').replace_cmd()<CR>",
            desc = "input replace vim command"
          },
          ['show_option_menu'] = {
            map = "<leader>o",
            cmd = "<cmd>lua require('spectre').show_options()<CR>",
            desc = "show option"
          },
          ['run_current_replace'] = {
            map = "<leader>rc",
            cmd = "<cmd>lua require('spectre.actions').run_current_replace()<CR>",
            desc = "replace current line"
          },
          ['run_replace'] = {
            map = "<leader>R",
            cmd = "<cmd>lua require('spectre.actions').run_replace()<CR>",
            desc = "replace all"
          },
          ['change_view_mode'] = {
            map = "<leader>v",
            cmd = "<cmd>lua require('spectre').change_view()<CR>",
            desc = "change result view mode"
          },
          ['change_replace_sed'] = {
            map = "trs",
            cmd = "<cmd>lua require('spectre').change_engine_replace('sed')<CR>",
            desc = "use sed to replace"
          },
          ['change_replace_oxi'] = {
            map = "tro",
            cmd = "<cmd>lua require('spectre').change_engine_replace('oxi')<CR>",
            desc = "use oxi to replace"
          },
          ['toggle_live_update']={
            map = "tu",
            cmd = "<cmd>lua require('spectre').toggle_live_update()<CR>",
            desc = "update change when vim write file."
          },
          ['toggle_ignore_case'] = {
            map = "ti",
            cmd = "<cmd>lua require('spectre').change_options('ignore-case')<CR>",
            desc = "toggle ignore case"
          },
          ['toggle_ignore_hidden'] = {
            map = "th",
            cmd = "<cmd>lua require('spectre').change_options('hidden')<CR>",
            desc = "toggle search hidden"
          },
          ['resume_last_search'] = {
            map = "<leader>l",
            cmd = "<cmd>lua require('spectre').resume_last_search()<CR>",
            desc = "resume last search before close"
          },
        },
        find_engine = {
          ['rg'] = {
            cmd = "rg",
            args = {
              '--color=never',
              '--no-heading',
              '--with-filename',
              '--line-number',
              '--column',
            },
            options = {
              ['ignore-case'] = {
                value= "--ignore-case",
                icon="[I]",
                desc="ignore case"
              },
              ['hidden'] = {
                value="--hidden",
                desc="hidden file",
                icon="[H]"
              },
            }
          },
        },
        replace_engine = {
          ['sed'] = {
            cmd = "sed",
            args = nil,
            options = {
              ['ignore-case'] = {
                value = "--ignore-case",
                icon = "[I]",
                desc = "ignore case"
              },
            }
          },
        },
        default = {
          find = {
            cmd = "rg",
            options = {"ignore-case"}
          },
          replace = {
            cmd = "sed"
          }
        },
        is_open_target_win = true,
        is_insert_mode = false,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  
  { "nvim-neotest/nvim-nio" },
  {"ewilazarus/preto"},
  
  -- Neotest для запуска тестов
  {
    "nvim-neotest/neotest",
    lazy = false,
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-go",
    },
    config = function()
      require "configs.neotest"
    end,
  },
  
  {
    "stevearc/dressing.nvim",
    lazy = false,
    opts = {}
  },
  {
    "lewis6991/gitsigns.nvim",
    lazy = false,
    config = function()
      require("gitsigns").setup(require("configs.gitsigns"))
    end,
  },
  {
    "sindrets/diffview.nvim",
    lazy = false,
    config = function()
      require("diffview").setup(require("configs.diffview"))
    end,
  },
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "lua-language-server",
        "stylua",
        "prettier",
        "gopls",
        "gofumpt",
        "goimports-reviser",
        "golines",
        "clang-format",
      }
    }
  },
  
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim", "lua", "vimdoc", "php",
        "html", "css", "javascript", "typescript", "go", "c", "cpp", "c_sharp"
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require('dap')
      
      -- Конфигурация адаптера для Go
      dap.adapters.go = {
        type = 'server',
        port = 38697, -- Должен совпадать с тем, что вы используете в конфигурациях
        executable = {
          command = 'dlv',
          args = { 'dap', '-l', '127.0.0.1:38697' },
        }
      }

      -- Конфигурация отладки Go
      dap.configurations.go = {
        {
            type = 'go',
            name = 'Launch',
            request = 'launch',
            mode = 'test',
            program = '${workspaceFolder}',
            env = {
               DELIVERY_API_CONF = '/Users/vladislav.saly/work/services/delivery-api/deployments/local.dev.env'
            },
        },
      }

      require("configs.cpp").setup_dap(dap)
  end
  },
  {
    "rcarriga/nvim-dap-ui",
    config = function()
      require("dapui").setup()

      -- Динамическое открытие и закрытие DAP UI в зависимости от событий
      require('dap').listeners.after.event_initialized["dapui_config"] = function()
        require("dapui").open()
      end

      require('dap').listeners.before.event_terminated["dapui_config"] = function()
        require("dapui").close()
      end

      require('dap').listeners.before.event_exited["dapui_config"] = function()
        require("dapui").close()
      end
    end,
  },

  {
    "github/copilot.vim",
    event = "InsertEnter",
    cmd = "Copilot",
    init = function()
      vim.g.copilot_no_tab_map = true
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp_tab = opts.mapping["<Tab>"].i
      opts.mapping["<Tab>"].i = function(fallback)
        local keys = vim.fn["copilot#Accept"] ""
        if keys ~= "" then
          require("cmp").close()
          vim.api.nvim_feedkeys(keys, "n", false)
        else
          cmp_tab(fallback)
        end
      end
    end,
  },

  -- Claude Code (floating window)
  {
    "greggh/claude-code.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "ClaudeCode", "ClaudeCodeContinue", "ClaudeCodeResume" },
    keys = {
      { "<leader>cc", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    },
    opts = {
      window = {
        position = "float",
        float = {
          width = "85%",
          height = "85%",
          row = "center",
          col = "center",
          relative = "editor",
          border = "rounded",
        },
      },
    },
  },
}
