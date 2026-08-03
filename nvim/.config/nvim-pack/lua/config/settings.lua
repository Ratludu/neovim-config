-- Setting line numbers
vim.o.number = true
vim.o.relativenumber = true

-- Enable mouse mode
vim.o.mouse = "a"

-- Dont show mode
vim.o.showmode = false

-- Save undo history
vim.o.undofile = true

-- tabs
local tab_length = 2
vim.o.tabstop = tab_length
vim.o.softtabstop = tab_length
vim.o.shiftwidth = tab_length
vim.o.expandtab = true

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- Appearance and display
vim.o.termguicolors = true
vim.o.signcolumn = "yes"

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- Show which line your cursor is on
vim.o.cursorline = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Confirm
vim.o.confirm = true

-- Sync clipboard
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- Lsp
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.diagnostic.config({ virtual_text = true })
