return {
  { "projekt0n/github-nvim-theme", name = "github-theme" },
  {
    "RRethy/base16-nvim",
    config = function()
      vim.opt.termguicolors = true
    end,
  },
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000, -- Ensure it loads first
  },
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
  },
  { "datsfilipe/vesper.nvim" },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "custom-dark",
    },
  },
}
