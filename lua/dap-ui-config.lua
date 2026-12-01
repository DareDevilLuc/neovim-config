local dap = require("dap")
local dapui = require("dapui")

dapui.setup()

-- Automatically open UI when debugging starts
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end

-- Automatically close UI when debugging ends
dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end

-- Toggle UI
vim.keymap.set("n", "<leader>du", dapui.toggle)
