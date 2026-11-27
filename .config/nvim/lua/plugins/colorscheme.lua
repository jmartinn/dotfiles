local M = {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
}

function M.config()
  -- `style` is rewritten by bin/theme-set (night/storm/moon).
  require("tokyonight").setup {
    style = "night",
  }
  vim.cmd.colorscheme "tokyonight"
end

return M
