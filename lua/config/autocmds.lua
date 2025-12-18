-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
vim.api.nvim_create_user_command("ThemeCatppuccin", function()
  vim.cmd.colorscheme("catppuccin")
end, {})

vim.api.nvim_create_user_command("ThemeVoid", function()
  vim.cmd.colorscheme("voidlight")
end, {})

vim.api.nvim_create_user_command("ThemeDarkvoid", function()
  vim.cmd.colorscheme("darkvoid")
end, {})

vim.api.nvim_create_user_command("ThemeNoirbuddy", function()
  vim.cmd.colorscheme("noirbuddy")
end, {})
