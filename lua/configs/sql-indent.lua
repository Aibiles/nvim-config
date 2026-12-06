local M = {}

function M.indentexpr()
    local lnum = vim.v.lnum
    local previous = vim.fn.prevnonblank(lnum - 1)
    if previous == 0 then
        return 0
    end

    local line = vim.fn.getline(previous):upper()
    local indent = vim.fn.indent(previous)
    if line:match("^%s*ALTER%s+TABLE%s") then
        return indent
    end
    if line:match("^%s*CREATE%s+TABLE%s.+%(%s*$") then
        return indent + vim.fn.shiftwidth()
    end
    if line:match("^%s*ADD%s+CONSTRAINT%s+%S+%s*$") then
        return indent + vim.fn.shiftwidth()
    end
    if line:match("^%s*FOREIGN%s+KEY%s*%b()%s*$") then
        local constraint = vim.fn.prevnonblank(previous - 1)
        if vim.fn.getline(constraint):upper():match("^%s*ADD%s+CONSTRAINT%s") then
            return vim.fn.indent(constraint) + vim.fn.shiftwidth()
        end
        return indent
    end
    if line:match("^%s*REFERENCES%s.+;%s*$") then
        return math.max(0, indent - vim.fn.shiftwidth())
    end

    local ok, result = pcall(function()
        if vim.treesitter.query.get("sql", "indents") then
            return require("nvim-treesitter").indentexpr()
        end
    end)
    return ok and result or -1
end

return M
