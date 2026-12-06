return {
    "stevearc/overseer.nvim",
    cmd = { "OverseerRun", "OverseerShell", "OverseerToggle" },
    keys = {
        { "<leader>or", "<cmd>OverseerRun<cr>", desc = "Run task" },
        { "<leader>ot", "<cmd>OverseerToggle<cr>", desc = "Toggle task list" },
    },
    opts = {},
}
