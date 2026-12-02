return {
  {
    "scottmckendry/cyberdream.nvim",
    enabled = not vim.g.opaque,
    priority = 1000,
    config = function()
      require("cyberdream").setup({
        variant = "auto",
        transparent = true,
        theme = "auto",
      })
      vim.cmd.colorscheme("cyberdream")
    end,
  },
  {
    "rebelot/kanagawa.nvim",
    config = function()
      require("kanagawa").setup({ theme = "wave" })
    end,
  },
  { "ellisonleao/gruvbox.nvim" },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        -- vim.o.background = "light"
        -- vim.cmd.colorscheme("gruvbox")
      end,
    },
  },
}
