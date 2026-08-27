vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)


-- Keybinds to make split navigation easier.
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })


-- clear highlight after search
vim.keymap.set('n', '<Esc><Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear highlight after search' })

-- jump back
vim.keymap.set('n', '<leader>p', '<C-^>', { desc = 'Jump to previous buffer' })

-- split vertical and horizontal
vim.keymap.set('n', '<leader>sv', '<cmd>vsplit<CR>', { desc = 'vertical split' })
vim.keymap.set('n', '<leader>sh', '<cmd>split<CR>', { desc = 'horizontal split' })

-- orgainise imports
vim.keymap.set("n", "<leader>oi", function()
  vim.lsp.buf.code_action({
    context = { only = { "source.organizeImports" } },
    apply = true,
  })
end, { desc = "Organize Imports" })
