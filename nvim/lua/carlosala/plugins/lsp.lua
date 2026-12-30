---@type LazySpec
return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile", "VeryLazy" },
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "mason-org/mason.nvim",
      "whoissethdaniel/mason-tool-installer.nvim",
      "mrcjkb/rustaceanvim",
      "b0o/schemastore.nvim",
    },
    config = function()
      local ensure_installed = {
        -- lsp
        "eslint-lsp",
        "json-lsp",
        "lua-language-server",
        "pyright",
        "ruff",
        "svelte-language-server",
        "tailwindcss-language-server",
        "yaml-language-server",

        -- formatters
        "prettier",
        "stylua",
        "taplo",
      }
      if vim.g.carlosala_latex then
        table.insert(ensure_installed, "texlab")
      end
      require("mason-tool-installer").setup({
        run_on_start = false,
        ensure_installed = ensure_installed,
      })
      require("mason-tool-installer").check_install(false) -- false stands for not updating, only installing

      vim.diagnostic.config({
        virtual_text = true,
        severity_sort = true,
        signs = { text = require("carlosala.icons").diagnostics },
      })

      vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("carlosala-lsp", { clear = true }),
        callback = function(args)
          local bufnr = args.buf
          local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
          local map = function(lhs, rhs)
            vim.keymap.set("n", lhs, rhs, { silent = true, buf = bufnr })
          end

          map("gd", "<Cmd>FzfLua lsp_definitions<CR>")
          map("grr", "<Cmd>FzfLua lsp_references<CR>")
          map("gri", "<Cmd>FzfLua lsp_implementations<CR>")
          map("grt", "<Cmd>FzfLua lsp_typedefs<CR>")

          if client:supports_method("textDocument/inlayHint", bufnr) then
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
          end

          if client.name == "ruff" then
            client.server_capabilities.hoverProvider = false -- pyright handles hover
          elseif client.name == "texlab" then
            ---@diagnostic disable-next-line: assign-type-mismatch
            client.server_capabilities.completionProvider = false -- we use `vimtex` completion!
            map("<LocalLeader>lw", "<Cmd>w<CR><Cmd>VimtexCountWords<CR>")
          end
        end,
      })

      local function get_python_path(root_dir)
        -- use active venv
        if vim.env.VIRTUAL_ENV then
          return table.concat({ vim.env.VIRTUAL_ENV, "bin", "python" }, "/")
        end

        -- find venv in current dir (no root for loose files)
        if root_dir then
          for _, pattern in ipairs({ "*", ".*" }) do
            local match = vim.fn.glob(table.concat({ root_dir, pattern, "pyvenv.cfg" }, "/"))
            if match ~= "" then
              return table.concat({ vim.fs.dirname(match), "bin", "python" }, "/")
            end
          end
        end

        -- fallback to system installation
        return nil
      end

      local cargo_jobs = tonumber(vim.env.CARGO_BUILD_JOBS)
      --- require("rustaceanvim")
      ---@type rustaceanvim.Opts
      vim.g.rustaceanvim = {
        server = {
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { targetDir = "target/nvim-rust-analyzer" },
              numThreads = cargo_jobs,
              cachePriming = { numThreads = cargo_jobs },
            },
          },
        },
      }

      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })
      vim.lsp.config("pyright", {
        before_init = function(_, conf)
          conf.settings.python.pythonPath = get_python_path(conf.root_dir)
        end,
      })
      vim.lsp.config("texlab", {
        settings = { texlab = { chktex = { onOpenAndSave = true } } },
      })
      vim.lsp.config("tsc", {
        settings = {
          ["js/ts"] = {
            preferences = { useAliasesForRenames = false },
            inlayHints = { variableTypes = { enabled = false } },
          },
        },
      })
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            schemaStore = { enable = false, url = "" },
            schemas = require("schemastore").yaml.schemas(),
          },
        },
      })

      local servers = {
        "clangd",
        "eslint",
        "jsonls",
        "lua_ls",
        "pyright",
        "ruff",
        "svelte",
        "tailwindcss",
        "tsc",
        "yamlls",
      }
      if vim.g.carlosala_latex then
        table.insert(servers, "texlab")
      end
      vim.lsp.enable(servers)
    end,
  },
}
