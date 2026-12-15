local add_on_event = require('vim-pack').add_on_event

add_on_event('BufWritePre', {
  {
    src = 'stevearc/conform.nvim',
    opts = {
      -- Leave me alone.
      notify_on_error = false,
      notify_no_formatters = false,

      formatters_by_ft = {
        json = { 'oxfmt' },
        jsonc = { 'oxfmt' },
        lua = { 'stylua' },
        rust = { 'rustfmt', lsp_format = 'fallback' },
        nix = { 'nixfmt' },
        yaml = { 'oxfmt' },
        -- For filetypes without a formatter:
        ['_'] = { 'trim_whitespace', 'trim_newlines' },
      },
    },
    on_setup = function()
      vim.api.nvim_create_autocmd('BufWritePre', {
        pattern = '*',
        callback = function(args)
          require('conform').format { bufnr = args.buf }
        end,
      })
    end,
  },
})
