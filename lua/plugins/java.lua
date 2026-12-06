return {
    {
        "nvim-java/nvim-java",
        -- 需 Neovim 0.11.5+（你有 0.12.6 ✓）
        ft = "java",
        dependencies = {
            "neovim/nvim-lspconfig",
            "mfussenegger/nvim-dap",
        },
        config = function()
            require("java").setup()
            vim.lsp.enable("jdtls")
        end,
    },
}
