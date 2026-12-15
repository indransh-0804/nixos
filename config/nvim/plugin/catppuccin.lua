local add = require('vim-pack').add

add {
  {
    src = 'catppuccin/nvim',
    module_name = 'catppuccin',
    opts = {
      flavour = 'mocha',
      background = { dark = 'mocha' },
      dim_inactive = {
        enabled = true,
        shade = 'dark',
        percentage = 0.15,
      },
      color_overrides = {
        mocha = {
          base = '#11111b',
          mantle = '#11111b',
          crust = '#11111b',
        },
      },
      integrations = {
        rainbow_delimiters = true,
        snacks = {
          enabled = true,
          indent_scope_color = 'overlay2',
        },
    },
  },
    on_setup = function()
      vim.cmd.colorscheme 'catppuccin'
    end,
  },
}
