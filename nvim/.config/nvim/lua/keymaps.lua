local opts = { noremap = true, silent = true }
local key = vim.keymap

-- Umumiy
key.set("n", "<leader>o", ":update<CR> :source<CR>")
key.set("i", "<C-s>", "<Esc>:w<CR>", opts)
key.set("n", "<C-s>", ":w<CR>", opts)
key.set("n", "<C-q>", "<cmd> q <CR>", opts)
-- key.set("n", "<leader>lf", vim.lsp.buf.format)
key.set("n", "<leader>lf", function()
	require("conform").format({ async = true })
end)
key.set("i", "jj", "<ESC>", { noremap = true, silent = true })

-- Plaginlar uchun (Pick, Oil)
key.set("n", ";;", function()
	MiniPick.builtin.files(nil, {
		tool = "rg",
	})
end)
key.set("n", "<leader>H", ":Pick help<CR>")
key.set("n", "-", ":Oil<CR>")

-- Telescope
--key.set("n", "<leader>ff", ":Telescope find_files<CR>", { desc = "Live Grep" })
--key.set("n", "<leader>fb", ":Telescope buffers<CR>", { desc = "Buffers" })
--key.set("n", "<leader>fh", ":Telescope help_tags<CR>", { desc = "Help" })

-- Snacks
key.set("n", "<leader>ff", function()
	Snacks.picker.files()
end, { desc = "Files" })
key.set("n", "<leader>fb", function()
	Snacks.picker.buffers()
end, { desc = "Buffers" })
key.set("n", "<leader>fg", function()
	Snacks.picker.grep()
end, { desc = "Grep" })

-- Clipboard
key.set({ "n", "v", "x" }, "<leader>y", '"+y<CR>')
key.set({ "n", "v", "x" }, "<leader>d", '"+d<CR>')

-- Window management
key.set("n", "<leader>v", "<C-w>v", opts)
key.set("n", "<leader>h", "<C-w>s", opts)
key.set("n", "<leader>se", "<C-w>=", opts)
key.set("n", "<leader>xs", ":close<CR>", opts)

-- Navigate between splits
key.set("n", "<C-k>", ":wincmd k<CR>", opts)
key.set("n", "<C-j>", ":wincmd j<CR>", opts)
key.set("n", "<C-h>", ":wincmd h<CR>", opts)
key.set("n", "<C-l>", ":wincmd l<CR>", opts)

-- Resize with arrows
key.set("n", "<Up>", ":resize -2<CR>", opts)
key.set("n", "<Down>", ":resize +2<CR>", opts)
key.set("n", "<Left>", ":vertical resize +2<CR>", opts)
key.set("n", "<Right>", ":vertical resize -2<CR>", opts)

-- Tabs
key.set("n", "<A-S-t>", ":tabnew<CR>", opts)
key.set("n", "<Tab>", ":tabn<CR>", opts)
key.set("n", "<S-Tab>", ":tabp<CR>", opts)
key.set("n", "<A-S-w>", ":tabclose<CR>", opts)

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

-- Diagnostics
key.set("n", "<leader>e", vim.diagnostic.open_float, opts) -- kursor turgan qatordagi xatoni ko'rsatadi
key.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, opts)
key.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, opts)
key.set("n", "<leader>fd", function()
	Snacks.picker.diagnostics()
end, opts) -- hammasini ro'yxatda
key.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- code action
