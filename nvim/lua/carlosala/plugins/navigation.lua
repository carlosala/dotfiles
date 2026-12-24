---@type LazySpec
return {
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("fzf-lua").setup({
        "border-fused",
        ---@diagnostic disable-next-line: missing-fields
        previewers = {
          builtin = {
            title_fnamemodify = function(path)
              return require("fzf-lua.path").relative_to(path, require("fzf-lua.utils").cwd())
            end,
          },
        },
        winopts = {
          backdrop = false,
          treesitter = { enabled = false },
        },
        grep = {
          hidden = true,
          multiprocess = true,
          rg_opts = '-g "!.git/" --column --line-number --no-heading --color=never --smart-case --max-columns=4096 -e',
          _headers = { "cwd" },
        },
        lsp = { async_or_timeout = true },
      })
      require("fzf-lua").register_ui_select()
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        actions = { open_file = { quit_on_open = true } },
        git = { ignore = false },
        view = { width = 40 },
        on_attach = function(bufnr)
          require("nvim-tree.api").map.on_attach.default(bufnr)
          vim.keymap.del("n", "<C-k>", { buf = bufnr })
        end,
      })
    end,
  },
  {
    "folke/todo-comments.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = true,
  },
}
