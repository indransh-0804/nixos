local M = {}

--- Diagnostic severities.
M.diagnostics = {
  ERROR = ' ',
  WARN = ' ',
  HINT = ' ',
  INFO = ' ',
}

--- LSP symbol kinds.
M.symbol_kinds = {
  Array = '󰅪',
  Class = '',
  Color = '󰏘',
  Constant = '󰏿',
  Constructor = '',
  Enum = '',
  EnumMember = '',
  Event = '',
  Field = '󰜢',
  File = '󰈙',
  Folder = '󰉋',
  Function = '󰆧',
  Interface = '',
  Keyword = '󰌋',
  Method = '󰆧',
  Module = '',
  Operator = '󰆕',
  Property = '󰜢',
  Reference = '󰈇',
  Snippet = '',
  Struct = '',
  Text = '',
  TypeParameter = '',
  Unit = '',
  Value = '',
  Variable = '󰀫',
}

--- Indentations
M.indent = {

  corner_top = '╭',
  corner_bottom = '╰',
  vertical_bar = '│',
}
--- Shared icons that don't really fit into a category.
M.misc = {
  bug = '',
  dashed_bar = '┊',
  ellipsis = '…',
  git = '',
  palette = '󰏘',
  robot = '󰚩',
  search = '',
  terminal = '',
  toolbox = '󰦬',
  vertical_bar = '│',
}

return M
