return {
    {
        "folke/trouble.nvim",
        opts = function(_, opts)
            opts.formatters = opts.formatters or {}

            local source_win

            local function is_editor(win)
                if not vim.api.nvim_win_is_valid(win) then
                    return false
                end

                local buf = vim.api.nvim_win_get_buf(win)

                return vim.bo[buf].buftype == "" and not vim.w[win].trouble
            end

            opts.formatters.relative_pos = function(ctx)
                local item = ctx.item
                local buf = item.buf or vim.fn.bufnr(item.filename)

                if not buf or buf < 1 then
                    return { text = "?" }
                end

                -- Pastikan window sumber masih valid.
                if not source_win or not is_editor(source_win) or vim.api.nvim_win_get_buf(source_win) ~= buf then
                    source_win = nil

                    local current = vim.api.nvim_get_current_win()

                    if is_editor(current) and vim.api.nvim_win_get_buf(current) == buf then
                        source_win = current
                    end
                end

                if not source_win then
                    return { text = "?" }
                end

                local current_line = vim.api.nvim_win_get_cursor(source_win)[1]

                local relative = item.pos[1] - current_line

                return {
                    text = string.format("%+d", relative),
                }
            end

            opts.modes = opts.modes or {}
            opts.modes.symbols = vim.tbl_deep_extend("force", opts.modes.symbols or {}, {
                -- title = "", hide title
                groups = {},
                format = "{relative_pos} {kind_icon} {symbol.name}",
                focus = false,
                win = {
                    title = false,
                    position = "left",
                    width = 60,
                },
            })

            local group = vim.api.nvim_create_augroup("TroubleRelativePosition", { clear = true })

            vim.api.nvim_create_autocmd("CursorMoved", {
                group = group,
                callback = function()
                    local win = vim.api.nvim_get_current_win()

                    if not is_editor(win) then
                        return
                    end

                    source_win = win

                    local trouble = require("trouble")

                    if not trouble.is_open("symbols") then
                        return
                    end

                    -- Hapus cache hasil render setiap item.
                    for _, item in ipairs(trouble.get_items("symbols")) do
                        if item.cache and item.cache.data then
                            for key in pairs(item.cache.data) do
                                if key:match("^render:") then
                                    item.cache[key] = nil
                                end
                            end
                        end
                    end

                    -- Render ulang dengan posisi relatif terbaru.
                    trouble.refresh("symbols")
                end,
            })
        end,
    },
}
