return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons", "nvim-lua/plenary.nvim" },
    config = function()
        vim.keymap.set('n', '<leader>ff', "<CMD>FzfLua files<CR>")
        vim.keymap.set('n', '<leader>fo', "<CMD>FzfLua oldfiles<CR>")
        vim.keymap.set('n', '<leader>fb', "<CMD>FzfLua buffers<CR>")
        vim.keymap.set('n', '<leader>fg', "<CMD>FzfLua live_grep<CR>")
    end,
}
