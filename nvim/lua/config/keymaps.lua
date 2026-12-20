-- general
vim.g.mapleader = " "

vim.keymap.set('n', '<leader>w', "<CMD>w<CR>")
vim.keymap.set('n', '<ESC>', '<Cmd>noh<CR>')
vim.keymap.set('n', '<leader>e', '<Cmd>Oil<CR>')
vim.keymap.set('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>zz')
vim.keymap.set('n', '<leader>c', '<Cmd>!cd %:p:h && gcc main.c && ./a.out<CR>')
vim.keymap.set('n', '<leader>pp',
    '<Cmd>!tmux kill-session -t playwright 2>/dev/null; tmux new-session -d -s playwright "npx playwright test --ui"<CR>')
