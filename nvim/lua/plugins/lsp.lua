 return {
{
    "neovim/nvim-lspconfig",
    config = function()
        -- Godot GDScript LSP
        vim.lsp.config("gdscript", {
            name = "godot",
            cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
            filetypes = { "gdscript" },
            root_markers = { "project.godot" },
        })
        vim.lsp.enable("gdscript")

        -- Godot shader LSP
        vim.lsp.config("gdshader-lsp", {
            name = "gdshader-lsp",
            cmd = {
                "~/.local/bin/gdshader-lsp",
            },
            filetypes = { "gdshader" },
            capabilities = vim.lsp.protocol.make_client_capabilities(),
            root_markers = { "project.godot" },
        })
        vim.lsp.enable("gdshader-lsp")
    end,
},

    {
    "mason-org/mason.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
        require("mason").setup()
    end,
    },

    {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    config = function()
        require("mason-lspconfig").setup()
    end,
    },
}
