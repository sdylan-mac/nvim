return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
   	"nvim-treesitter/nvim-treesitter",
   	opts = {
   		ensure_installed = {
   			"vim", "lua", "vimdoc",
        "html", "css", "go",
        "python", "git_config",
   		},
   	},
   },

  -- Sarah updates ...
  {
    "mfussenegger/nvim-dap",

    dependencies = {
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
      "rcarriga/nvim-dap-ui",

      --Golang debugging
      "leoluz/nvim-dap-go",
    },
    config = function()
      local dap = require("dap")
      local widgets = require("dap.ui.widgets")
      
      local ok, dapui = pcall(require, "dapui")
      if not ok then
        return
      end

      local text_ok, dap_text = pcall(require, "nvim-dap-virtual-text")
      if not text_ok then
        return
      end

      dapui.setup()
      dap_text.setup()

      --- Golang ---
      require("dap-go").setup()
    end
  },
  {
    "leoluz/nvim-dap-go",
    config = function()
      require "configs.nvim-dap-go"
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio"
    },
    config = function()
      require "configs.nvim-dap-ui"
    end,
  },
}
