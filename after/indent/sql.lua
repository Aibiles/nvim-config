-- Apply SQL indentation after Neovim's built-in indent script.
vim.opt_local.autoindent = true
vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2
vim.opt_local.indentexpr = "v:lua.require'configs.sql-indent'.indentexpr()"

local undo = "setlocal autoindent< expandtab< shiftwidth< softtabstop< indentexpr<"
vim.b.undo_indent = vim.b.undo_indent and (vim.b.undo_indent .. " | " .. undo) or undo
