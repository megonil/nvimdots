return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      local langs = { "c", "rust", "javascript", "typescript", "cpp", "lua", "vim", "vimdoc", "query", "markdown",
        "markdown_inline", "go", "nim", "zig", "ocaml", "scala", "elixir", "heex", "haskell", "nasm", "html", "astro" }

      local ts = require('nvim-treesitter')
      ts.setup()
      ts.install(langs)

      vim.api.nvim_create_autocmd('filetype', {
        pattern = langs,
        callback = function()
          vim.treesitter.start()
        end
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("nvim-treesitter.config").setup {
        select = {
          enable = true,

          -- Automatically jump forward to textobj, similar to targets.vim
          lookahead = true,

          keymaps = {
            -- Functions
            ["mF"] = "@function.outer", -- select around function (mnemonic: "Motion Function")
            ["mf"] = "@function.inner", -- select inside function

            ["aF"] = "@function.outer", -- select around function (mnemonic: "Motion Function")
            ["if"] = "@function.inner", -- select inside function

            -- Classes / structs
            ["mC"] = "@class.outer", -- around class
            ["mc"] = "@class.inner", -- inside class

            -- Parameters
            ["mp"] = "@parameter.outer", -- around parameter
            ["mP"] = "@parameter.inner", -- inside parameter

            -- Scopes / blocks
            ["ms"] = { query = "@local.scope", query_group = "locals", desc = "Select local scope" },
          },

          selection_modes = {
            ['@parameter.outer'] = 'v', -- charwise
            ['@function.outer'] = 'V',  -- linewise
            ['@class.outer'] = '<c-v>', -- blockwise
          },                            -- If you set this to `true` (default is `false`) then any textobject is
          -- extended to include preceding or succeeding whitespace. Succeeding
          -- whitespace has priority in order to act similarly to eg the built-in
          -- `ap`.
          --
          -- Can also be a function which gets passed a table with the keys
          -- * query_string: eg '@function.inner'
          -- * selection_mode: eg 'v'
          -- and should return true or false
          include_surrounding_whitespace = true,
        },
      }
    end,
  },
}
