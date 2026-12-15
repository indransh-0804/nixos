local map = vim.keymap.set

-- Keeping the cursor centered.
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll downwards' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll upwards' })
map('n', 'n', 'nzzzv', { desc = 'Next result' })
map('n', 'N', 'Nzzzv', { desc = 'Previous result' })

-- Indent while remaining in visual mode.
map('v', '<', '<gv')
map('v', '>', '>gv')

-- Formatting.
map('n', 'gQ', 'mzgggqG`z<cmd>delmarks z<cr>zz', { desc = 'Format buffer' })

-- Window navigation
map("n", "<C-Up>",    "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-Down>",  "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-Left>",  "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-Right>", "<C-w>l", { desc = "Go to Right Window" })

-- Window resizing
map("n", "<C-h>", "<cmd>resize +2<cr>",          { desc = "Increase Window Height" })
map("n", "<C-j>", "<cmd>resize -2<cr>",          { desc = "Decrease Window Height" })
map("n", "<C-k>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-l>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move lines
map("n", "<A-Up>",   "<cmd>move .-2<cr>==",                    { desc = "Move Line Up" })
map("n", "<A-Down>", "<cmd>move .+1<cr>==",                    { desc = "Move Line Down" })
map("i", "<A-Up>",   "<esc><cmd>move .-2<cr>==gi",             { desc = "Move Line Up" })
map("i", "<A-Down>", "<esc><cmd>move .+1<cr>==gi",             { desc = "Move Line Down" })
map("v", "<A-Up>",   ":move '<-2<cr>gv=gv",                    { desc = "Move Selection Up" })
map("v", "<A-Down>", ":move '>+1<cr>gv=gv",                    { desc = "Move Selection Down" })

-- Buffers
map("n", "<A-Left>",  "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<A-Right>", "<cmd>bnext<cr>",     { desc = "Next Buffer" })

-- New file
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- Tab navigation.
map('n', '<leader>tc', '<cmd>tabclose<cr>', { desc = 'Close tab page' })
map('n', '<leader>tn', '<cmd>tab split<cr>', { desc = 'New tab page' })
map('n', '<leader>to', '<cmd>tabonly<cr>', { desc = 'Close other tab pages' })

-- Poweful <esc>.
map({ 'i', 's', 'n' }, '<esc>', function()
    ---@diagnostic disable: undefined-field
    if require('luasnip').expand_or_jumpable() then
        require('luasnip').unlink_current()
    end
    ---@diagnostic enable: undefined-field
    vim.cmd 'noh'
    return '<esc>'
end, { desc = 'Escape, clear hlsearch, and stop snippet session', expr = true })

-- Make U opposite to u.
map('n', 'U', '<C-r>', { desc = 'Redo' })

-- Escape and save changes.
map({ 's', 'i', 'n', 'v' }, '<C-s>', '<esc>:w<cr>', { desc = 'Exit insert mode and save changes' })
map({ 's', 'i', 'n', 'v' }, '<C-S-s>', function()
    vim.g.skip_formatting = true
    return '<esc>:w<cr>'
end, { desc = 'Exit insert mode and save changes (without formatting)', expr = true })

-- Clear multicursors.
map('n', '<C-q>', function()
    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace 'nvim.multicursor', 0, -1)
end, { desc = 'Clear multicursors' })

-- Quickly go to the end of the line while in insert mode.
map({ 'i', 'c' }, '<C-l>', '<C-o>A', { desc = 'Go to the end of the line' })

-- Package manager.
map('n', '<leader>pu', '<cmd>packupdate<cr>', { desc = 'Update packages' })
map('n', '<leader>ps', '<cmd>packupdate ++lockfile<cr>', { desc = 'Sync packages to lockfile' })
