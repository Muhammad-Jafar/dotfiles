vim.keymap.set("n", "<leader>d", function()
    require("snacks").dashboard.open()
end, { desc = "Open Snacks Dashboard" })

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")

vim.keymap.set("n", "<leader>fO", function()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    vim.cmd(line .. ",$foldopen!")
end, {
    desc = "Open folds below cursor",
})

vim.keymap.set("n", "<leader>fC", function()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    vim.cmd(line .. ",$foldclose!")
end, {
    desc = "Close folds below cursor",
})
