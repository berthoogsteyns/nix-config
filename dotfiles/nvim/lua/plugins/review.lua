return {
  {
    "georgeguimaraes/review.nvim",
    version = "v1.9.1",
    dependencies = {
      { "esmuellert/codediff.nvim", version = "v2.49.2" },
      "MunifTanjim/nui.nvim",
    },
    cmd = { "Review" },
    keys = {
      { "<leader>r", "<cmd>Review<cr>", desc = "Review" },
      { "<leader>R", "<cmd>Review commits<cr>", desc = "Review commits" },
    },
    opts = {},
  },
}
