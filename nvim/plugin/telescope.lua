vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" }
})


local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
-- need to fix the speed error: position_encoding param is requrired
-- vim.keymap.set('n', 'grr', builtin.lsp_references, { desc = 'Telescope get lsp_references' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'Telescope diagnostics tags' })
vim.keymap.set('n', '<leader>fx', '<cmd>TodoTelescope keywords=TODO,FIX<CR>', { desc = 'Telescope diagnostics tags' })
vim.keymap.set('n', '<leader>fc', builtin.commands, { desc = 'Telescope vim commands' })
vim.keymap.set('n', '<leader>fgc', builtin.git_commits, { desc = 'Telescope git commits' })
vim.keymap.set('n', '<leader>fn', function()
  builtin.find_files {
    cwd = vim.fn.stdpath("config")
  }
end)
vim.keymap.set('n', 'gr', builtin.lsp_references, { desc = 'Telescope go to references' })
vim.keymap.set('n', 'gd', builtin.lsp_definitions, { desc = 'Telescope go to definition' })
