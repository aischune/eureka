vim.pack.add({
	'https://github.com/neovim/nvim-lspconfig',
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/stevearc/conform.nvim",
	{ src = "https://github.com/Saghen/blink.pairs", version = "v0.5.0" },
	{ src = "https://github.com/Saghen/blink.cmp",   version = "v1.10.2" },
	"https://github.com/j-hui/fidget.nvim",
	"https://github.com/darazaki/indent-o-matic",
	"https://github.com/stevearc/overseer.nvim",
})

require("blink.pairs").setup({})

local function select(dir)
	return function(cmp) cmp["select_" .. dir]({ auto_insert = false }) end
end
require("blink.cmp").setup({
	keymap = {
		preset = "none",
		["<C-y>"] = { "accept" },
		["<C-space>"] = { "accept" },

		["<C-n>"] = { select("next") },
		["<C-p>"] = { select("prev") },

		["<C-c>"] = { "hide" },
	},
})

require("mason").setup({
	ui = {
		icons = {
			package_installed = "󰄳 ",
			package_pending = " ",
			package_uninstalled = " ",
		},
	},
})

require("mason-lspconfig").setup()

vim.keymap.set("n", "gl", vim.diagnostic.open_float)
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "gr", vim.lsp.buf.references)

vim.keymap.set("n", "<leader>ld", vim.lsp.buf.type_definition)
vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action)
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename)
vim.keymap.set("n", "<leader>lf", function()
	vim.lsp.buf.format({ async = true })
end)

vim.keymap.set('v', '<leader>f', function()
	vim.lsp.buf.format({
		range = {
			["start"] = vim.api.nvim_buf_get_mark(0, '<'),
			["end"] = vim.api.nvim_buf_get_mark(0, '>'),
		}
	})
end, { desc = "Format selection" })

require("conform").setup({
	formatters_by_ft = {
		typst = { "typstyle" },
		-- lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		-- python = { "isort", "black" },
		-- You can customize some of the format options for the filetype (:help conform.format)
		-- rust = { "rustfmt", lsp_format = "fallback" },
		-- Conform will run the first available formatter
		-- javascript = { "prettierd", "prettier", stop_after_first = true },
	},
})

require("overseer").setup()

require("fidget").setup({
	progress = {
		display = {
			done_icon = "",
		}
	}
})
