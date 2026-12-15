local add = require('vim-pack').add

add {
  { src = 'nvim-mini/mini.icons', setup = false },
  {
    src = 'folke/which-key.nvim',
    opts = {
      preset = 'modern',
      delay = 200,
    },
  },
}
