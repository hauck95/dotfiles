return {
    "wnkz/monoglow.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
        require("monoglow").setup({
            -- Change the "glow" color
            on_colors = function(colors)
                colors.glow = "#74b72a"
            end
        })
        vim.cmd("colorscheme monoglow")
        -- selection color
        vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
            group = vim.api.nvim_create_augroup('Color', {}),
            pattern = "*",
            callback = function()
                vim.api.nvim_set_hl(0, "Visual", { bg = "#FEE715", fg = "#101820" })
            end
        })
    end,
}
