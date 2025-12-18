return {
  -- Отладчик (DAP client)
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      -- Адаптер для Go
      "leoluz/nvim-dap-go",
      -- Интерфейс для DAP
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      -- Настройка nvim-dap-go
      require("dap-go").setup()
      -- Настройка DAP UI (опционально, но рекомендуется)
      local dapui = require("dapui")
      dapui.setup()
    end,
    keys = {
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "Toggle Breakpoint",
      },
      {
        "<leader>dc",
        function()
          require("dap").continue()
        end,
        desc = "Continue",
      },
      {
        "<leader>dt",
        function()
          require("dap-go").debug_test()
        end,
        desc = "Debug Go Test",
      },
    },
  },
}
