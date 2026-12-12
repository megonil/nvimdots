return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp", "L3MON4D3/LuaSnip" },
    opts = {
      servers = {
        lua_ls = {},
        bashls = {},
        prismals = {},
        rust_analyzer = {
          settings = {
            ["rust-analyzer"] = {
              inlayHints = {
                bindingModeHints = { enable = true },
                chainingHints = { enable = true },
                closingBraceHints = { enable = true },
                parameterHints = { enable = true },
                typeHints = { enable = true },
              },
            }
          },
        },
        zls = {},
        ocamllsp = {},
        nimls = {},
        clangd = {
          cmd = {
            "clangd",
            "--compile-commands-dir=build",
            "--background-index",
            "--clang-tidy",
            "--clang-tidy-checks=*",
            "--completion-style=detailed",
            "--all-scopes-completion",
            "--cross-file-rename",
            "--function-arg-placeholders=false",
            "--fallback-style=llvm",
            "--offset-encoding=utf-16",
            "--pch-storage=memory",
          },
        },
        lexical = {},
        metals = {},
        astro = {
          init_options = {
            typescript = {
              tsdk = "/usr/lib/node_modules/typescript/lib"
            }
          }
        },
        glsl_analyzer = {},
        ts_ls = {},
        eslint = {},
        pyright = {},
        cmake = {},
        marksman = {},
        yamlls = {},
        mesonlsp = {},
        svelte = {},
        html = {},
        tailwindcss = {},
        cssls = {},
        hls = {
          settings = {
            haskell = {
              formattingProvider = "fourmolu"
            }
          }
        },
        dockerls = {},
        jdtls = {},
        gopls = {
          settings = {
            gopls = {
              buildFlags = {
                "-tags=functional"
              },
              staticcheck = true,
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            }
          }
        },
      },
    },
    config = function(_, opts)
      local blink = require("blink.cmp")
      -- Use capabilities
      for server, server_opts in pairs(opts.servers) do
        server_opts.capabilities = blink.get_lsp_capabilities(server_opts.capabilities)
        vim.lsp.config[server] = server_opts
        vim.lsp.enable(server)
      end
    end,
  },
  {
    "mason-org/mason.nvim",
    config = true
  }
}
