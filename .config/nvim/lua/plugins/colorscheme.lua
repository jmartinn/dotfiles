local M = {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
}

function M.config()
  -- `style` is rewritten by theme-set (night/storm/moon).
  require("tokyonight").setup {
    style = "night",
    transparent = true,
    styles = { floats = "transparent" },
    -- Tokyo Night paints nvim-tree with an opaque sidebar color.
    on_highlights = function(hl, c)
      hl.NvimTreeNormal.bg = c.none
      hl.NvimTreeNormalNC.bg = c.none
      hl.NvimTreeWinSeparator.bg = c.none
      hl.NvimTreeWinSeparator.fg = c.border
    end,
  }
  vim.cmd.colorscheme "tokyonight"
end

return M
