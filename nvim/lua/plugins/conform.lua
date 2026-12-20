return {
    "stevearc/conform.nvim",
    opts = {
        formatters_by_ft = {
            javascript = { "prettier" },
            typescript = { "prettier" },
        },
        format_on_save = function(bufnr)
            local ft = vim.bo[bufnr].filetype

            if ft == "javascript" or ft == "typescript" then
                return {
                    timeout_ms = 500,
                    lsp_format = "fallback",
                }
            end
        end,
    },
}
