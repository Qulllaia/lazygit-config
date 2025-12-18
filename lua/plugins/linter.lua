return {
  -- nvim-treesitter: JS/TS и C# синтаксис
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "javascript",
        "typescript",
        "tsx",
        "json",
        "html",
        "css",
        "c_sharp", -- Добавляем C# поддержку
      })
    end,
  },
  { "Hoffs/omnisharp-extended-lsp.nvim", lazy = true },
  -- LSP для TS/JS и C#
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason-org/mason-lspconfig.nvim", -- ✅ Правильное название
    },
    opts = {
      servers = {
        -- Настройки для TypeScript/JavaScript
        tsserver = {
          settings = {
            completions = {
              completeFunctionCalls = true,
            },
          },
        },
        omnisharp = {
          handlers = {
            ["textDocument/definition"] = function(...)
              return require("omnisharp_extended").handler(...)
            end,
          },
          keys = {
            {
              "gd",
              LazyVim.has("telescope.nvim") and function()
                require("omnisharp_extended").telescope_lsp_definitions()
              end or function()
                require("omnisharp_extended").lsp_definitions()
              end,
              desc = "Goto Definition",
            },
          },
          enable_roslyn_analyzers = true,
          organize_imports_on_format = true,
          enable_import_completion = true,
        },
        eslint = {
          settings = {
            format = true,
          },
          on_attach = function(client, bufnr)
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = bufnr,
              callback = function() end,
            })
          end,
        },
      },
    },
  },

  -- Mason: инструменты (новое название)
  {
    "mason-org/mason.nvim", -- ✅ Правильное название
    opts = {
      ensure_installed = {
        -- JS/TS инструменты
        "typescript-language-server",
        "eslint_d",
        "prettierd",

        -- C# инструменты
        "omnisharp",
        "netcoredbg",
        "csharpier",
        "netcoredbg",
        "fantomas",
      },
    },
  },

  -- Mason LSP Config (новое название)
  {
    "mason-org/mason-lspconfig.nvim", -- ✅ Правильное название
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "tsserver",
        "eslint",
        "omnisharp",
      },
      automatic_installation = true,
    },
  },

  -- DAP для отладки
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      require("dap").adapters.coreclr = {
        type = "executable",
        command = "netcoredbg",
        args = { "--interpreter=vscode" },
      }

      require("dap").configurations.cs = {
        {
          type = "coreclr",
          name = "Launch .NET Core",
          request = "launch",
          program = function()
            return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
          end,
        },
      }
    end,
  },

  -- Neotest для тестов (опционально)
  {
    "nvim-neotest/neotest",
    enabled = false, -- ⚠️ Временно отключаем если есть проблемы
    dependencies = {
      "haydenmeade/neotest-jest",
      "Issafalcon/neotest-dotnet",
    },
    opts = {
      adapters = {
        ["neotest-jest"] = {
          jestCommand = "npm test --",
          jestConfigFile = "jest.config.js",
        },
        ["neotest-dotnet"] = {},
      },
    },
  },
}
