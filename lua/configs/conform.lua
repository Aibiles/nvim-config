local options = {
    formatters_by_ft = {
        lua = { "stylua" },
        c = { "clang-format-kr" },
        cpp = { "clang-format" },
        java = { "clang-format-java" },
        -- go = { "gofumpt", "goimports-reviser", "golines" },
        python = { "ruff_format", "ruff_fix" },
        sql = { "sql_formatter", "tsql_constraints" },
        css = { "prettier" },
        html = { "prettier" },
    },

    formatters = {
        sql_formatter = {
            -- Pass a file so the CLI reads the complete input.
            args = {
                "-l",
                "tsql",
                "-c",
                '{"tabWidth":2}',
                "-o",
                "$FILENAME",
                "$FILENAME",
            },
            stdin = false,
        },
        tsql_constraints = {
            command = "python3",
            args = {
                vim.fn.stdpath "config"
                    .. "/scripts/format_tsql_constraints.py",
            },
        },
        ["clang-format-kr"] = {
            inherit = "clang-format",
            prepend_args = {
                "-style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, "
                    .. "BreakBeforeBraces: Custom, BraceWrapping: {AfterFunction: true}, "
                    .. "AllowShortFunctionsOnASingleLine: None, AllowShortIfStatementsOnASingleLine: Never, "
                    .. "AllowShortLoopsOnASingleLine: false}",
            },
        },
        ["clang-format-java"] = {
            inherit = "clang-format",
            prepend_args = {
                "-style={BasedOnStyle: Google, IndentWidth: 4, ContinuationIndentWidth: 4, UseTab: Never}",
            },
        },
        -- -- C & C++
        ["clang-format"] = {
            prepend_args = {
                "-style={ \
                        IndentWidth: 4, \
                        TabWidth: 4, \
                        UseTab: Never, \
                        AccessModifierOffset: 0, \
                        IndentAccessModifiers: true, \
                        PackConstructorInitializers: Never}",
            },
        },
        -- -- Golang
        -- ["goimports-reviser"] = {
        --     prepend_args = { "-rm-unused" },
        -- },
        -- golines = {
        --     prepend_args = { "--max-len=80" },
        -- },
        -- -- Lua
        stylua = {
            prepend_args = {
                "--column-width",
                "80",
                "--line-endings",
                "Unix",
                "--indent-type",
                "Spaces",
                "--indent-width",
                "4",
                "--quote-style",
                "AutoPreferDouble",
            },
        },
    },

    format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 500,
        lsp_format = "fallback",
    },
}

return options
