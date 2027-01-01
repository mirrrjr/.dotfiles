-- 2. KEYS ------------------------------------------------------------------
local map = vim.keymap.set
map("i", "jj", "<ESC>", { noremap = true, silent = true })
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
map('n', '<leader>w', '<cmd>write<CR>', { desc = 'Save file' })
map('n', '<leader>q', '<cmd>quit<CR>', { desc = 'Close window' })
map('n', '<A-h>', '<C-w>h', { desc = 'Window left' })
map('n', '<A-j>', '<C-w>j', { desc = 'Window down' })
map('n', '<A-k>', '<C-w>k', { desc = 'Window up' })
map('n', '<A-l>', '<C-w>l', { desc = 'Window right' })
map('x', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move lines down' })
map('x', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move lines up' })

-- Window management
map("n", "sv", "<C-w>v", { desc = 'Split vertical' })
map("n", "ss", "<C-w>s", { desc = 'Split horizontal' })
map("n", "se", "<C-w>=", { desc = 'Equal split windows' })

-- Tabs
map("n", "<A-S-t>", ":tabnew<CR>", { desc = 'Create new tab' })
map("n", "<Tab>", ":tabn<CR>", { desc = 'Next tab' })
map("n", "<S-Tab>", ":tabp<CR>", { desc = 'Preview tab' })
map("n", "<A-S-w>", ":tabclose<CR>", { desc = 'Close tab' })

-- Tab sarlavhalari: faqat fayl nomi
function _G.MyTabline()
    local s = ""
    local current = vim.fn.tabpagenr()

    for i = 1, vim.fn.tabpagenr("$") do
        local winnr = vim.fn.tabpagewinnr(i)
        local bufnr = vim.fn.tabpagebuflist(i)[winnr]
        local name = vim.fn.bufname(bufnr)

        if name == "" then
            name = "[No Name]"
        else
            name = vim.fn.fnamemodify(name, ":t")
        end

        name = name:gsub("%%", "%%%%")

        if vim.bo[bufnr].modified then
            name = name .. " +"
        end

        s = s .. (i == current and "%#TabLineSel#" or "%#TabLine#")
        s = s .. "%" .. i .. "T " .. i .. ": " .. name .. " "
    end

    return s .. "%#TabLineFill#%T"
end

vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.MyTabline()"

-- Flash the text you copy --------------------------------------------------
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Flash the text you copied',
    callback = function() vim.hl.hl_op() end,
})
