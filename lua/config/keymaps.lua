-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<C-z>", "<nop>")
vim.keymap.set("i", "<C-z>", "<nop>")
vim.keymap.set("v", "<C-z>", "<nop>")

vim.keymap.set("n", "<C-j>", "8j")
vim.keymap.set("n", "<C-k>", "8k")

vim.keymap.set("n", "<A-q>", function()
  if #vim.fn.getbufinfo({ buflisted = 1 }) > 1 then
    vim.cmd("bnext | bdelete #")
  else
    vim.cmd("quit")
  end
end)
vim.keymap.set("t", "<C-n>", "<C-\\><C-n>", { noremap = true })
vim.keymap.set("v", "<A-k>", ":move '<-2<CR>gv=gv")
vim.keymap.set("v", "<A-j>", ":move '>+1<CR>gv=gv")

vim.keymap.set("v", "<A-m>", "gsa")

vim.keymap.set("n", "<A-t>", ":terminal<CR>")
