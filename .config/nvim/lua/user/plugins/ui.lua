vim.pack.add({
	"https://github.com/romus204/tree-sitter-manager.nvim",
	"https://github.com/rose-pine/neovim",
	"https://github.com/nvim-mini/mini.diff",
	"https://github.com/saghen/blink.indent",
	"https://github.com/folke/zen-mode.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/folke/zen-mode.nvim",
})

local highlights = {
	StatusLine              = { fg = "love", bg = "love", blend = 10 },
	StatusLineNC            = { fg = "subtle", bg = "surface" },
	StatusLineTerm          = { fg = "foam", bg = "foam", blend = 10 }, -- also what my tmux uses
	WinSeparator            = { fg = "#2e202f" },

	CurSearch               = { fg = "base", bg = "leaf", inherit = false },
	Search                  = { fg = "text", bg = "leaf", blend = 20, inherit = false },

	FloatTitle              = { link = "FloatBorder" },
	TelescopeBorder         = { fg = "overlay", bg = "overlay" },
	TelescopeNormal         = { fg = "subtle", bg = "overlay" },
	TelescopeSelection      = { fg = "text", bg = "highlight_med" },
	TelescopeSelectionCaret = { fg = "love", bg = "highlight_med" },
	TelescopeMultiSelection = { fg = "text", bg = "highlight_high" },
	TelescopeTitle          = { fg = "base", bg = "love" },
	TelescopePromptTitle    = { fg = "base", bg = "pine" },
	TelescopePreviewTitle   = { fg = "base", bg = "iris" },
	TelescopePromptNormal   = { fg = "text", bg = "surface" },
	TelescopePromptBorder   = { fg = "surface", bg = "surface" },

	Number                  = { fg = "love" },

	BlinkIndentBlue         = { fg = "foam" },
	BlinkIndentViolet       = { fg = "iris" },
	BlinkIndentOrange       = { fg = "rose" },

	MiniDiffSignAdd         = { link = 'GitSignsAdd' },
	MiniDiffSignChange      = { link = 'GitSignsChange' },
	MiniDiffSignDelete      = { link = 'GitSignsDelete' },
}

require("rose-pine").setup({
	highlight_groups = highlights,
	styles = {
		bold = false,
		italic = false,
		transparency = false,
	},
})

vim.cmd("colorscheme rose-pine")
vim.opt.statusline = " %f %m %= %l:%c  "

require("tree-sitter-manager").setup({})
require("nvim-web-devicons").setup()

require('blink.indent').setup({
	mappings = {
		-- which lines around the scope are included for 'ai': 'top', 'bottom', 'both', or 'none'
		border = 'both',
		-- set to '' to disable
		-- textobjects (e.g. `y2ii` to yank current and outer scope)
		object_scope = 'ii',
		object_scope_with_border = 'ai',
		-- motions
		goto_top = '[i',
		goto_bottom = ']i',
	},
	static = {
		char = '▏',
	},
	scope = {
		indent_at_cursor = true, -- clamp to indent level of cursor
		char = '▏',
	},
})

require('mini.diff').setup({
	view = {
		style = "sign",
		signs = {
			add    = '▎',
			change = '▎',
			delete = '▎',
		},
	},
})

require("zen-mode").setup({
	window = {
		backdrop = 1, -- dont change backdrop colour
		width = 120,
		options = {
			number = false,
			relativenumber = false,
		},
	},

	plugins = { tmux = { enabled = true } },
})

vim.keymap.set("n", "<leader>z", "<cmd>ZenMode<cr>")
