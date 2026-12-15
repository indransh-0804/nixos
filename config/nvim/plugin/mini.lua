local add = require('vim-pack').add

add {
  { src = 'nvim-mini/mini.pairs', setup = true },
  { src = 'nvim-mini/mini.comment', setup = true },
  {
    src = 'nvim-treesitter/nvim-treesitter-textobjects',
    setup = false,
  },
  {
    src = 'nvim-mini/mini.ai',
    opts = function()
      local miniai = require 'mini.ai'

      return {
        n_lines = 300,
        -- TODO: Add more custom entries?
        custom_textobjects = {
          f = miniai.gen_spec.treesitter({ a = '@function.outer', i = '@function.inner' }, {}),
        },
        -- Disable error feedback.
        silent = true,
        -- Don't use the previous or next text object.
        search_method = 'cover',
        mappings = {
          -- Disable next/last variants.
          around_next = '',
          inside_next = '',
          around_last = '',
          inside_last = '',
        },
      }
    end,
  },
  {
    src = 'nvim-mini/mini.surround',
    opts = {
      n_lines = 300,
      silent = true,
    },
  },
  {
    src = 'nvim-mini/mini.bufremove',
    on_setup = function()
      vim.keymap.set('n', '<leader>bd', function()
        require('mini.bufremove').delete(0, false)
      end, { desc = 'Delete current buffer' })
    end,
  },
}
