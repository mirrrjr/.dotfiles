-- 3. PLUGINS ---------------------------------------------------------------
local map = vim.keymap.set

vim.pack.add({
	"https://github.com/catppuccin/nvim",
	"https://github.com/nvim-mini/mini.nvim", -- icons, statusline, pairs, files
	"https://github.com/folke/which-key.nvim", -- shows your keymaps
	"https://github.com/ibhagwan/fzf-lua", -- find anything
	"https://github.com/lewis6991/gitsigns.nvim", -- git signs
	"https://github.com/nvim-treesitter/nvim-treesitter", -- better highlighting
	"https://github.com/neovim/nvim-lspconfig", -- language server settings
	"https://github.com/mason-org/mason.nvim", -- installs language servers
	"https://github.com/stevearc/conform.nvim", -- format on save
	"https://github.com/stevearc/oil.nvim",
})

-- 4. THE LOOK --------------------------------------------------------------
vim.cmd.colorscheme("catppuccin-latte")

require("mini.icons").setup()
require("mini.statusline").setup()
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.files").setup()
require("oil").setup({
	default_file_explorer = true,
	columns = { "icon" },
	view_options = { show_hidden = true },
})

map("n", "<leader>e", ":Oil<CR>", { desc = "Oil file explorer" })

--map('n', '<leader>e', function()
--    MiniFiles.open(vim.api.nvim_buf_get_name(0))
--end, { desc = 'File explorer' })

require("which-key").setup({
	preset = "helix",
	spec = {
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
	},
})

-- 5. FINDING THINGS --------------------------------------------------------
local fzf = require("fzf-lua")
fzf.setup()
map("n", "<leader>ff", fzf.files, { desc = "Files" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Text in project" })
map("n", "<leader>fb", fzf.buffers, { desc = "Open buffers" })
map("n", "<leader>fh", fzf.helptags, { desc = "Help" })
map("n", "<leader>fr", fzf.oldfiles, { desc = "Recent files" })

-- 6. GIT -------------------------------------------------------------------
local gs = require("gitsigns")
gs.setup()
map("n", "]h", function()
	gs.nav_hunk("next")
end, { desc = "Next change" })
map("n", "[h", function()
	gs.nav_hunk("prev")
end, { desc = "Previous change" })
map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview change" })
map("n", "<leader>gb", gs.blame_line, { desc = "Blame line" })

-- 7. BETTER COLORS (tree-sitter) -------------------------------------------
require("nvim-treesitter").install({
	"python",
	"javascript",
	"html",
	"css",
	"bash",
	"json",
	"cpp",
	"rust",
})
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
})
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
			vim.cmd("TSUpdate")
		end
	end,
})
