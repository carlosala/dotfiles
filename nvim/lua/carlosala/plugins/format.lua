---@type LazySpec
return {
  {
    "stevearc/conform.nvim",
    dependencies = { "mason-org/mason.nvim" },
    cmd = "ConformInfo",
    keys = {
      {
        "<Leader>b",
        function()
          require("conform").format({ async = true })
        end,
        mode = { "n", "x" },
      },
    },
    config = function()
      local formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        rust = { "rustfmt" },
        toml = { "taplo" },
      }
      for _, ft in ipairs({
        "css",
        "html",
        "javascript",
        "json",
        "jsonc",
        "markdown",
        "mdx",
        "typescript",
        "typescriptreact",
        "vue",
        "yaml",
      }) do
        formatters_by_ft[ft] = { "prettier" }
      end
      if vim.g.carlosala_latex then
        formatters_by_ft.bib = { "bibclean" }
        formatters_by_ft.tex = { "latexindent" }
      end

      require("conform").setup({
        formatters_by_ft = formatters_by_ft,
        default_format_opts = { lsp_format = "fallback" },
        formatters = {
          bibclean = { command = "bibclean", stdin = true },
          latexindent = { prepend_args = { "-g", "/dev/null", "-m", "-rv" } },
        },
      })
    end,
  },
}
