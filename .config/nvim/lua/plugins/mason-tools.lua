-- Non-LSP tools that are not in brew/Brewfile (stylua, ruff, ktlint, ... come
-- from Homebrew; gofmt/rustfmt from their toolchains).
local M = {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "mason-org/mason.nvim" },
  cmd = { "MasonToolsInstall", "MasonToolsUpdate", "MasonToolsClean" },
  event = { "BufReadPre", "BufNewFile" },
}

function M.config()
  require("mason-tool-installer").setup {
    ensure_installed = { "prettierd" },
  }
end

return M
