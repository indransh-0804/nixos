local add = require('vim-pack').add

add {
  {
    src = 'mfussenegger/nvim-lint',
    module_name = 'lint',
    on_setup = function()
      require('lint').linters_by_ft = {
        rust = { 'clippy' },
        nix = { 'statix' },
        zsh = { 'shellcheck' },
      }
    end,
  },
}
