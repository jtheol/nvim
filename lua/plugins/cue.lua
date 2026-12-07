return {
  {
    "jtheol/cue.nvim",
    opts = {
      provider = "claude",
      lmstudio = { model = "qwen4-35b-a3b" },
      highlights = {
        CueNormal = { fg = "#ededed", bg = "#1f1f1f" },
        CueBorder = { fg = "#52a8ff", bg = "#1f1f1f" },
        CueTitle = { fg = "#c472fb", bg = "#1f1f1f", bold = true },
        CueFooter = { fg = "#676767", bg = "#1f1f1f", italic = true },
      },
    },
    keys = {
      {
        "<leader>ce",
        function()
          require("cue").explain()
        end,
        mode = "x",
        desc = "Explain selection (cue)",
      },
      {
        "<leader>cw",
        function()
          require("cue").write()
        end,
        mode = { "n", "x" },
        desc = "Write code at cursor (cue)",
      },
    },
  },
}
