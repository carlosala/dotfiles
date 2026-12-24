---@type LazySpec
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter-context",
    },
    config = function()
      local ensure_installed = {
        "bash",
        "c",
        "jsdoc", -- it's not installed automatically when starting a js/ts file
        "lua",
        "markdown",
        "markdown_inline",
        "query",
        "regex",
        "vim",
        "vimdoc",
      }
      require("nvim-treesitter").install(ensure_installed)

      local ignored_langs = { latex = true }
      local all_langs = {}

      for k in pairs(require("nvim-treesitter.parsers")) do
        all_langs[k] = true
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("UserTreesitter", {}),
        callback = function(args)
          local buf = args.buf
          local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype) or vim.bo[buf].filetype
          if not all_langs[lang] or ignored_langs[lang] then
            return
          end
          -- async on first install: the buffer may no longer be current when this runs
          require("nvim-treesitter").install(lang):await(function()
            if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then
              return
            end
            -- without an indents query, keep Vim's own indent script
            if vim.treesitter.query.get(lang, "indents") then
              vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
            for _, win in ipairs(vim.fn.win_findbuf(buf)) do
              -- this means we are in `vim-fugitive` situation
              if vim.wo[win][0].foldmethod ~= "diff" then
                vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo[win][0].foldmethod = "expr"
                vim.wo[win][0].foldenable = false
              end
            end
          end)
        end,
      })
      require("treesitter-context").setup({ max_lines = 10, multiline_threshold = 4 })

      -- register mdx
      vim.filetype.add({ extension = { mdx = "mdx" } })
      vim.treesitter.language.register("markdown", "mdx")
    end,
  },
}
