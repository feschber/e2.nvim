if vim.g.loaded_tree_sitter_e2 then
  return
end
vim.g.loaded_tree_sitter_e2 = true

vim.filetype.add({ extension = { e2 = "e2" } })
vim.treesitter.language.register("e2", "e2")

vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    local ok, parsers = pcall(require, "nvim-treesitter.parsers")
    if not ok then
      return
    end
    parsers.e2 = {
      install_info = {
        url = "https://github.com/feschber/tree-sitter-e2.git",
        branch = "master",
        files = { "src/parser.c" },
      },
    }
  end,
})

