require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
-- Sarah Changes --

local opts = { silent = true }
-- Core DAP
map("n", "<F5>", function() require("dap").continue() end, opts)
map("n", "<F10>", function() require("dap").step_over() end, opts)
map("n", "<F11>", function() require("dap").step_into() end, opts)
map("n", "<F12>", function() require("dap").step_out() end, opts)

map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, opts)
map("n", "<leader>dB", function()
  require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, opts)

map("n", "<leader>dr", function() require("dap").repl.open() end, opts)
map("n", "<leader>dl", function() require("dap").run_last() end, opts)
map("n", "<leader>dq", function() require("dap").terminate() end, opts)

-- DAP UI (if installed)
map("n", "<leader>du", function() require("dapui").toggle() end, opts)

-- Go helpers (if nvim-dap-go installed)
map("n", "<leader>dt", function() require("dap-go").debug_test() end, opts)
map("n", "<leader>df", function() require("dap-go").debug_test_file() end, opts)

pcall(function()
  local wk = require("which-key")
  wk.add({
    { "<leader>d", group = "debug" },
    { "<leader>db", desc = "Toggle breakpoint" },
    { "<leader>dB", desc = "Conditional breakpoint" },
    { "<leader>dr", desc = "Open REPL" },
    { "<leader>dl", desc = "Run last" },
    { "<leader>dq", desc = "Terminate" },
    { "<leader>du", desc = "Toggle DAP UI" },
    { "<leader>dt", desc = "Debug test" },
    { "<leader>df", desc = "Debug test file" },
  })
end)

map("n", "<F9>", function() require("dap").toggle_breakpoint() end, opts)

