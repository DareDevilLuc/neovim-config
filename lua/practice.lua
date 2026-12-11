local practice_mode = false

vim.keymap.set("n", "<leader>tp", function()
    practice_mode = not practice_mode

    -- Toggle diagnostics
    vim.diagnostic.enable(not practice_mode)

    -- Toggle blink.cmp
    vim.b.completion = not practice_mode

    print("Practice Mode: " .. (practice_mode and "ON" or "OFF"))
end, { desc = "Toggle Practice Mode" })
