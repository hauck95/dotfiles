require("config.lazy")
require("config.options")
require("config.keymaps")

-- remove vim warning
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            }
        }
    }
})
