-- Strip trailing white-spaces.
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- Highlight on yank.
vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({
      higroup = "IncSearch",
      timeout = 40,
    })
  end,
})

-- Recover filetype for buffers loaded outside :edit's codepath.
vim.api.nvim_create_autocmd("BufWinEnter", {
  callback = function(args)
    if vim.bo[args.buf].filetype == "" then
      vim.api.nvim_buf_call(args.buf, function()
        vim.cmd("doautocmd filetypedetect BufRead")
      end)
    end
  end,
})

-- Map dot- prefixed repo files to their real filetypes.
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  callback = function()
    local name = vim.fn.expand("<afile>:t")
    if name:match("^dot%-") then
      local ft = vim.filetype.match({ filename = name:gsub("^dot%-", ".") })
      if ft and ft ~= "" then
        vim.bo.filetype = ft
      end
    end
  end,
})

-- Create LSP-based shortcuts.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserKeymap", { clear = true }),
  callback = function(event)
    local opts = { buffer = event.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  end,
})

-- Set comment string for SQL files.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "sql",
  callback = function()
    vim.bo.commentstring = "-- %s"
  end,
})

-- Auto-load buffer on disk change.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})
