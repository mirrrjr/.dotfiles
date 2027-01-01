-- lua/lsp_config.lua
-- 8. LANGUAGE SERVERS (LSP) ------------------------------------------------
local map = vim.keymap.set

require("mason").setup()
-- Bir marta ishga tushiring:
--   :MasonInstall lua-language-server pyright clangd typescript-language-server
--   :MasonInstall intelephense html-lsp css-lsp json-lsp tailwindcss-language-server
--   :MasonInstall stylua ruff clang-format prettier

vim.lsp.config("lua_ls", {
	settings = { Lua = { workspace = { library = { vim.env.VIMRUNTIME } } } },
})

vim.lsp.enable({
	"lua_ls", -- Lua
	"pyright", -- Python
	"clangd", -- C / C++
	"ts_ls", -- JavaScript / TypeScript
	"intelephense", -- PHP (Laravel uchun)
	"html", -- HTML
	"cssls", -- CSS
	"jsonls", -- JSON
	"tailwindcss", -- Tailwind (faqat Tailwind loyihalarida ishga tushadi)
})

vim.diagnostic.config({
	virtual_text = true,
	severity_sort = true,
})

-- LSP buferga ulanganda faqat shu buferda ishlaydigan tugmalar
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
	callback = function(ev)
		local function opts(desc)
			return { buffer = ev.buf, desc = desc }
		end
		map("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
		map("n", "gr", vim.lsp.buf.references, opts("References"))
		map("n", "K", vim.lsp.buf.hover, opts("Hover docs"))
		map("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename symbol"))
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts("Code action"))
	end,
})

map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Explain error" })

-- 9. AUTO-COMPLETE (built in) ----------------------------------------------
vim.o.autocomplete = true
vim.o.complete = "o,.,w,b"
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.o.pumheight = 10
vim.o.pumborder = "rounded"

-- 10. FORMATTING -----------------------------------------------------------
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_format" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		php = { "pint" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		javascriptreact = { "prettier" },
		typescriptreact = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		json = { "prettier" },
	},
	formatters = {
		-- Laravel Pint: avval loyiha ichidagi vendor/bin/pint ni qidiradi,
		-- topilmasa global 'pint' ni ishlatadi
		pint = {
			command = function(_, ctx)
				local bin = vim.fs.find("vendor/bin/pint", {
					upward = true,
					path = vim.fs.dirname(ctx.filename),
				})[1]
				return bin or "pint"
			end,
			args = { "$FILENAME" },
			stdin = false,
		},
	},
	format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
})

map({ "n", "v" }, "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
