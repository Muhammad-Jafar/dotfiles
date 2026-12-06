local M = {}

local function get_source()
    local buf = vim.api.nvim_get_current_buf()
    local path = vim.api.nvim_buf_get_name(buf)

    -- Read directly from the current buffer, including scratch buffers.
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

    local filename = vim.b[buf].xan_source_name or (path ~= "" and vim.fn.fnamemodify(path, ":t")) or "buffer.csv"

    local filetype = vim.b[buf].xan_source_filetype or (vim.bo[buf].filetype ~= "" and vim.bo[buf].filetype) or "csv"

    return {
        input = table.concat(lines, "\n") .. "\n",
        filename = filename,
        filetype = filetype,
    }
end

local function open_result(output, label, source)
    local lines = vim.split(output, "\n", { plain = true })

    -- Remove trailing empty line.
    if lines[#lines] == "" then
        table.remove(lines)
    end

    if #lines == 0 then
        lines = { "" }
    end

    local buf = vim.api.nvim_create_buf(true, true)

    local filename = vim.fn.fnamemodify(source.filename, ":t:r")

    vim.api.nvim_buf_set_name(buf, string.format("xan://%s/%s-%d", filename, label, vim.uv.hrtime()))

    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].swapfile = false
    vim.bo[buf].filetype = source.filetype

    -- Preserve source metadata for subsequent operations.
    vim.b[buf].xan_source_name = source.filename
    vim.b[buf].xan_source_filetype = source.filetype

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

    -- Replace the current buffer without creating a split.
    vim.api.nvim_set_current_buf(buf)

    vim.notify(string.format("Xan: %s completed (%d rows)", label, math.max(0, #lines - 1)), vim.log.levels.INFO)
end

local function run(args, label)
    local source = get_source()

    local command = { "xan", unpack(args) }

    vim.system(command, {
        text = true,
        stdin = source.input,
    }, function(result)
        vim.schedule(function()
            if result.code ~= 0 then
                vim.notify((result.stderr ~= "" and result.stderr) or "Xan command failed", vim.log.levels.ERROR)
                return
            end

            open_result(result.stdout, label, source)
        end)
    end)
end

local function prompt(message, callback)
    vim.ui.input({ prompt = message }, function(value)
        if value and value ~= "" then
            callback(value)
        end
    end)
end

local number_format_expression = [[
if(
  typeof(try(float(_))) eq "none",
  _,
  if(
    abs(float(_)) >= 1000000,
    fmt(
      "{}jt",
      replace(
        to_fixed(float(_) / 1000000, 1),
        /,0$/,
        ""
      )
    ),
    if(
      abs(float(_)) >= 1000,
      fmt(
        "{}K",
        replace(
          to_fixed(float(_) / 1000, 1),
          /,0$/,
          ""
        )
      ),
      _
    )
  )
)
]]

-- Filter rows.
vim.api.nvim_create_user_command("XanFilter", function()
    prompt("Filter expression: ", function(expression)
        run({ "filter", expression }, "filter")
    end)
end, {})

-- Select columns.
vim.api.nvim_create_user_command("XanSelect", function()
    prompt("Columns to select: ", function(columns)
        run({ "select", columns }, "select")
    end)
end, {})

-- Sort numerically.
-- Use :XanSort! for descending order.
vim.api.nvim_create_user_command("XanSort", function(opts)
    local function execute(column)
        local args = { "sort", "-N", "-s", column }

        if opts.bang then
            table.insert(args, "-R")
        end

        run(args, opts.bang and "sort-desc" or "sort-asc")
    end

    if opts.args ~= "" then
        execute(opts.args)
    else
        prompt("Column to sort: ", execute)
    end
end, {
    nargs = "?",
    bang = true,
})

-- Transform an existing column.
vim.api.nvim_create_user_command("XanTransform", function()
    prompt("Column to transform: ", function(column)
        prompt("Moonblade expression: ", function(expression)
            run({ "transform", column, expression }, "transform")
        end)
    end)
end, {})

-- Add calculated columns.
vim.api.nvim_create_user_command("XanMap", function()
    prompt("Moonblade expression: ", function(expression)
        run({ "map", expression }, "map")
    end)
end, {})

-- Format numbers.
vim.api.nvim_create_user_command("XanFormatNumber", function(opts)
    local function execute(column)
        run({ "transform", column, number_format_expression }, "format-number")
    end

    if opts.args ~= "" then
        execute(opts.args)
    else
        prompt("Column to format: ", execute)
    end
end, {
    nargs = "?",
})

-- Run arbitrary xan subcommands.
vim.api.nvim_create_user_command("XanRun", function(opts)
    local args = vim.deepcopy(opts.fargs)
    run(args, args[1] or "result")
end, {
    nargs = "+",
})

return M
