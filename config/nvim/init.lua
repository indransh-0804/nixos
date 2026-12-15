-- Enable the experimental Lua module loader.
vim.loader.enable()

-- General setup and goodies (order matters here).
require 'settings'
require 'keymaps'
require 'autocmds'
require 'marks'
require 'lsp'

-- Interactive textual undotree:
vim.cmd.packadd 'nvim.undotree'

-- Enable the new experimental command-line features.
require('vim._core.ui2').enable {
  enable = true,
  msg = { target = 'msg' },
}
