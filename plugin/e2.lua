if vim.g.loaded_tree_sitter_e2 then
  return
end
vim.g.loaded_tree_sitter_e2 = true

require("e2").setup()
