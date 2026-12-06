return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                -- for linter and formatter
                ruff = {
                    init_options = {
                        settings = {
                            organizeImports = true,
                            fixAll = true,
                        },
                    },
                },
                -- for lsp and typeChecking
                pyright = {
                    settings = {
                        python = {
                            analysis = {
                                typeCheckingMode = "off", -- options: off, basic, strict
                                autoImportCompletions = true,
                            },
                        },
                    },
                },
            },
        },
    },

    -- format on save with ruff format
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                python = { "ruff_format" },
            },
        },
    },
}
