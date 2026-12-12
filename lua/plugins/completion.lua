return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = {
      "saghen/blink.lib"
    },
    opts = {
      snippets = {
        preset = "luasnip"
      },
      keymap = {
        preset = "default",
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_next", "fallback" },
        -- ["<S-k>"] = { "show_signature", "hide_signature", "fallback" }
      },

      signature = { enabled = true },

      appearance = {
        nerd_font_variant = "mono"
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" }
      },

      fuzzy = { implementation = "prefer_rust_with_warning" },

      completion = {
        keyword = { range = "full" },

        trigger = {
          prefetch_on_insert = true
        },

        documentation = {
          auto_show = true
        }
      }
    }
  },
  {
    "L3MON4D3/LuaSnip",
    -- follow latest release.
    version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
    -- install jsregexp (optional!).
    build = "make install_jsregexp",
    opts = function(_, opts)
      local ls = require("luasnip")
      ls.config.set_config {
        history = true,
        updateevents = "TextChanged,TextChangedI",
        enable_autosnippets = true
      }

      vim.keymap.set({ "i" }, "<C-K>", function() ls.expand() end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<C-L>", function() ls.jump(1) end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<C-J>", function() ls.jump(-1) end, { silent = true })

      require("luasnip.loaders.from_vscode").lazy_load() -- friendly-snippets
      require("luasnip.loaders.from_lua").lazy_load({
        paths = vim.fn.stdpath("config") .. "/snippets"
      })
    end
  },
  {
    "nvim-ts-autotag",
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require('nvim-ts-autotag').setup {
        opts = {
          enable_close_on_slash = true,
        }
      }
    end
  }
}
