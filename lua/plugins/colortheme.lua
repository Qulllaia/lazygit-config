return {
  -- {
  --   "christerso/voidlight-lazyvim-theme",
  --   name = "voidlight",
  --   priority = 1000,
  --   config = function()
  --     require("voidlight").setup()
  --     vim.cmd.colorscheme("voidlight")
  --   end,
  -- },

  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false, -- or remove this line because by default it's false
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("moonfly")
    end,
  },
  { "lewis6991/gitsigns.nvim", opts = {} },
}
