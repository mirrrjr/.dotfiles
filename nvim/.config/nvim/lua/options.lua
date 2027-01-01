-- 1. OPTIONS (the leader key must come first) ------------------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.number = true         -- show line numbers
vim.o.relativenumber = true -- count lines from the cursor
vim.o.expandtab = true      -- Tab key inserts spaces
vim.o.shiftwidth = 4        -- 4 spaces per indent
vim.o.tabstop = 4
vim.o.ignorecase = true     -- search ignores case...
vim.o.smartcase = true      -- ...unless you type a capital
vim.o.cursorline = true     -- highlight the current line
vim.o.signcolumn = 'yes'    -- keep space for git and error signs
vim.o.scrolloff = 8         -- keep 8 lines above and below the cursor
vim.o.splitright = true     -- new windows open right and below
vim.o.splitbelow = true
vim.o.undofile = true       -- undo still works after closing the file
vim.o.confirm = true        -- ask before losing unsaved changes
vim.o.winborder = 'rounded' -- rounded borders on popups
vim.o.cmdheight = 0
vim.schedule(function()     -- share the system clipboard
    vim.o.clipboard = 'unnamedplus'
end)
