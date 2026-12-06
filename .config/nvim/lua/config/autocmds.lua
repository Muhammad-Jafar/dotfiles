-- load xan
require("config.xan")

-- Coloring selected for files
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", {
            bg = "#343B46",
            bold = true,
        })
    end,
})

-- Close [No name] buffer when entering a file
vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        local current = vim.api.nvim_get_current_buf()

        if vim.bo[current].buftype ~= "" or vim.api.nvim_buf_get_name(current) == "" then
            return
        end

        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if
                buf ~= current
                and vim.api.nvim_buf_is_loaded(buf)
                and vim.bo[buf].buftype == ""
                and vim.api.nvim_buf_get_name(buf) == ""
                and not vim.bo[buf].modified
            then
                local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

                if #lines == 1 and lines[1] == "" then
                    vim.api.nvim_buf_delete(buf, { force = false })
                end
            end
        end
    end,
})

-- Open trouble automatically when a file opened
local trobule = vim.api.nvim_create_augroup("AutoTroubleSymbols", {
    clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
    group = trobule,
    pattern = "*",
    callback = function(ev)
        local buf = ev.buf

        -- Hanya untuk buffer file normal.
        if vim.bo[buf].buftype ~= "" then
            return
        end

        if vim.api.nvim_buf_get_name(buf) == "" then
            return
        end

        -- Tunggu LSP selesai attach.
        vim.api.nvim_create_autocmd("LspAttach", {
            group = trobule,
            buffer = buf,
            once = true,
            callback = function()
                vim.schedule(function()
                    if not vim.api.nvim_buf_is_valid(buf) then
                        return
                    end

                    if vim.api.nvim_get_current_buf() ~= buf then
                        return
                    end

                    vim.cmd("Trouble symbols open focus=false")
                end)
            end,
        })
    end,
})
