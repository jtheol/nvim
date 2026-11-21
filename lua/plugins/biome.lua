-- Biome handles formatting, import sorting, and safe lint fixes on save,
-- replacing Prettier and ESLint.
local biome_filetypes = {
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "json",
  "jsonc",
  "css",
  "graphql",
}

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        biome = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      for _, ft in ipairs(biome_filetypes) do
        opts.formatters_by_ft[ft] = { "biome-check" }
      end

      opts.formatters = opts.formatters or {}
      -- Only run where a biome.json exists, so projects without one keep their
      -- files untouched instead of getting Biome's defaults (tabs).
      opts.formatters["biome-check"] = { require_cwd = true }
    end,
  },
}
