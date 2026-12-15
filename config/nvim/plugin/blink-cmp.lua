local add = require('vim-pack').add

add {
  { src = 'nvim-tree/nvim-web-devicons', setup = false },
  { src = 'onsails/lspkind.nvim', setup = false },
  { src = 'xzbdmw/colorful-menu.nvim', module_name = 'colorful-menu', setup = true },
  { src = 'saghen/blink.lib', setup = false },
  {
    src = 'L3MON4D3/LuaSnip',
    module_name = 'luasnip',
    setup = false,
  },
  {
    src = 'saghen/blink.cmp',
    opts = {
      keymap = { preset = 'super-tab' },
      completion = {
        list = {
          selection = { preselect = true, auto_insert = true },
          max_items = 10,
        },
        menu = {
          draw = {
            gap = 2,
            columns = {
              { 'kind_icon' },
              { 'label', gap = 1 },
              { 'kind' },
            },
            components = {
              kind_icon = {
                text = function(ctx)
                  -- Files from the path source get a devicon; directories fall through to lspkind.
                  if ctx.source_name == 'Path' and ctx.kind ~= 'Folder' then
                    local icon = require('nvim-web-devicons').get_icon(ctx.label)
                    if icon then
                      return icon
                    end
                  end
                  return require('lspkind').symbolic(ctx.kind, { mode = 'symbol' })
                end,
                highlight = function(ctx)
                  if ctx.source_name == 'Path' and ctx.kind ~= 'Folder' then
                    local icon, hl = require('nvim-web-devicons').get_icon(ctx.label)
                    if icon then
                      return hl
                    end
                  end
                  return ctx.kind_hl
                end,
              },
              kind = {
                highlight = function(ctx)
                  return ctx.kind_hl
                end,
              },
              label = {
                text = function(ctx)
                  return require('colorful-menu').blink_components_text(ctx)
                end,
                highlight = function(ctx)
                  return require('colorful-menu').blink_components_highlight(ctx)
                end,
              },
            },
          },
        },
        documentation = { auto_show = true, auto_show_delay_ms = 2999 },
        ghost_text = { enabled = true, show_with_menu = true },
      },
      snippets = { preset = 'luasnip' },
      cmdline = { enabled = false },
      sources = {
        -- Disable some sources in comments and strings.
        default = function()
          local sources = { 'lsp', 'buffer' }
          local ok, node = pcall(vim.treesitter.get_node)

          if ok and node then
            if not vim.tbl_contains({ 'comment', 'line_comment', 'block_comment' }, node:type()) then
              table.insert(sources, 'path')
            end
            if node:type() ~= 'string' then
              table.insert(sources, 'snippets')
            end
          end

          return sources
        end,
      },
    },
    on_setup = function()
      require('blink.cmp').build():pwait()
    end,
  },
}
