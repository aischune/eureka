vim.pack.add({
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/kevinhwang91/nvim-bqf",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/NeogitOrg/neogit",
	"https://github.com/sindrets/diffview.nvim",
	"https://github.com/aserowy/tmux.nvim",
	{ src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" }
})

local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")

telescope.setup({
	defaults = {
		prompt_prefix = "  ",
		selection_caret = "  ",
		multi_icon = " + ",
		entry_prefix = "  ",
		initial_mode = "insert",
		mappings = {
			i = {
				["<Esc>"] = actions.close,
				["<A-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
			},
		},
		sorting_strategy = "ascending",
		layout_strategy = "horizontal",
		layout_config = {
			horizontal = {
				prompt_position = "top",
				preview_width = 0.6,
				results_width = 0.4,
			},
			vertical = {
				mirror = false,
			},
			width = 0.85,
			height = 0.75,
			preview_cutoff = 120,
		},
	},
})

vim.keymap.set("n", "<leader><space>", builtin.find_files)
vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fw", builtin.live_grep)
vim.keymap.set("n", "<leader>fb", builtin.buffers)
vim.keymap.set("n", "<leader>fh", builtin.help_tags)
vim.keymap.set("n", "<leader>fo", builtin.oldfiles)
vim.keymap.set("n", "<leader>ft", builtin.builtin)
vim.keymap.set("n", "<leader>fk", builtin.keymaps)

require('bqf').setup()
vim.api.stupid_window("qf")

require("oil").setup({
	float = {
		border = "single",
		max_height = 25,
		max_width = 65,
	},
})

vim.api.stupid_window("oil")
vim.keymap.set("n", "<leader>e", "<cmd>Oil --float<cr>")

require("diffview").setup({ show_help_hints = false })
require("neogit").setup()

vim.api.stupid_window("DiffviewFiles", "<cmd>DiffviewClose<cr>")
vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>")

local tmux = require("tmux")
tmux.setup({
	copy_sync = { enable = false },
	navigation = { enable_default_keybindings = false },
	resize = { enable_default_keybindings = false },
})

vim.keymap.set({ "n", "v", "i", "t" }, "<A-h>", tmux.move_left)
vim.keymap.set({ "n", "v", "i", "t" }, "<A-l>", tmux.move_right)
vim.keymap.set({ "n", "v", "i", "t" }, "<A-j>", tmux.move_bottom)
vim.keymap.set({ "n", "v", "i", "t" }, "<A-k>", tmux.move_top)

vim.keymap.set({ "n", "v", "i", "t" }, "<C-h>", tmux.resize_left)
vim.keymap.set({ "n", "v", "i", "t" }, "<C-l>", tmux.resize_right)
vim.keymap.set({ "n", "v", "i", "t" }, "<C-j>", tmux.resize_bottom)
vim.keymap.set({ "n", "v", "i", "t" }, "<C-k>", tmux.resize_top)

local harpoon = require("harpoon")
harpoon:setup({})

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

-- quick swap
for i = 1, 9 do
	vim.keymap.set("n", "<leader>" .. i, function()
		require("harpoon"):list():select(i)
	end)
end
