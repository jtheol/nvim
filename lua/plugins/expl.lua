return {
  {
    "jtheol/expl.nvim",
    opts = {
      highlights = {
        ExplNormal = { fg = "#ededed", bg = "#1f1f1f" },
        ExplBorder = { fg = "#52a8ff", bg = "#1f1f1f" },
        ExplTitle = { fg = "#c472fb", bg = "#1f1f1f", bold = true },
        ExplFooter = { fg = "#676767", bg = "#1f1f1f", italic = true },
      },
    },
    keys = {
      {
        "<leader>ce",
        function()
          require("expl").explain()
        end,
        mode = "x",
        desc = "Explain selection (expl)",
      },
    },
  },
}
