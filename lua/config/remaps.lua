local opts = {
  noremap = true,
  silent = true
}

function map(mode, keybind, action)
  vim.keymap.set(mode, keybind, action, opts)
end

vim.api.nvim_set_keymap('i', 'jk', '<Esc>', opts)

map("v", "J", ":m '>+1<CR>gv=gv:")
map("v", "K", ":m '<-2<CR>gv=gv:")
map("n", "<leader>s", function()
  vim.lsp.buf.format()
end)

map("n", "<leader>bl", ":ls<CR>")
