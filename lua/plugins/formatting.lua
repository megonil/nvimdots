return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatter_by_ft = {
        astro = { "prettier" }
      },

      format_on_save = {
        timeout_ms = "1000",
        lsp_format = "fallback"
      }
    }
  }
}
