return {
  "stevearc/oil.nvim",
  opts = {
    view_options = {
      is_always_hidden = function(name, _)
        return name == ".."
      end,
      is_hidden_file = function(name, _)
        return vim.endswith(name, ".uid")
      end,
    },
  },
  dependencies = {
    { "echasnovski/mini.icons", opts = {} },
  },
  lazy = false,
}
