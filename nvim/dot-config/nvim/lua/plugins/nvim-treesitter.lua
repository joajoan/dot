return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- Install parsers for commonly used languages.
    require("nvim-treesitter").install({
      "git_config",
      "git_rebase",
      "gitattributes",
      "gitcommit",
      "gitignore",
      "lua",
      "markdown",
      "markdown_inline",
      "python",
      "sql",
      "rust",
      "yaml",
    })
    -- Enable treesitter highlighting wherever a parser is available.
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}