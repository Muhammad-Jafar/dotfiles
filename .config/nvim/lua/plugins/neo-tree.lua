return {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
        window = {
            position = "right",
            width = 30,
        },
        filesystem = {
            bind_to_cwd = true,
            follow_current_file = {
                enabled = true,
            },
        },
        hide_root_node = true,
    },
}
