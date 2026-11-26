-- Autocommands
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.hl.on_yank { timeout = 200 }
  end,
})

-- Remove trailing whitespace on save (keeps cursor/view; skips Markdown,
-- where two trailing spaces are a hard line break, and diffs/patches)
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  callback = function(event)
    local bo = vim.bo[event.buf]
    if not bo.modifiable or bo.binary or vim.tbl_contains({ "markdown", "diff", "gitsendemail" }, bo.filetype) then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd [[keepjumps keeppatterns silent! %s/\s\+$//e]]
    vim.fn.winrestview(view)
  end,
})

-- Resize splits on window resize
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  callback = function()
    vim.cmd "tabdo wincmd ="
  end,
})

-- Close some filetypes with <q>
autocmd("FileType", {
  group = augroup("close_with_q", { clear = true }),
  pattern = {
    "help",
    "man",
    "qf",
    "lspinfo",
    "checkhealth",
    "oil",
    "Trouble",
    "lazy",
    "mason",
    "TelescopePrompt",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
    vim.keymap.set("n", "Q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- Check if file changed outside of nvim
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup("checktime", { clear = true }),
  command = "checktime",
})

-- Wrap and spell check in text files
autocmd("FileType", {
  group = augroup("wrap_spell", { clear = true }),
  pattern = { "gitcommit", "markdown", "text", "tex" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- Conceal math symbols (VimTeX); the global default is conceallevel=0
autocmd("FileType", {
  group = augroup("tex_conceal", { clear = true }),
  pattern = { "tex", "plaintex" },
  callback = function()
    vim.opt_local.conceallevel = 2
  end,
})
