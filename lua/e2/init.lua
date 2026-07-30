local function setup()
  local configs = require('nvim-treesitter.parsers')

  configs.e2 = {
    install_info = {
      url = 'https://github.com/feschber/tree-sitter-e2.git',
      files = { 'src/parser.c' }, -- note that some parsers also require src/scanner.c or src/scanner.cc
      branch = 'master',
    },
  }

  configs.e2ir = {
    install_info = {
      url = 'https://github.com/mrdgo/tree-sitter-e2ir.git', -- local path or git repo
      files = { 'src/parser.c' }, -- note that some parsers also require src/scanner.c or src/scanner.cc
      branch = 'main',
    },
  }

  vim.filetype.add({
    extension = {
      e2 = 'e2',
    },
    pattern = {
      ['.*/e2compiler/.*.ir'] = 'e2ir',
    },
  })
end

return {
  setup = setup,
}
