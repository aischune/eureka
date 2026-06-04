---@diagnostic disable: undefined-field

local map = vim.keymap.set
local del = vim.keymap.del

vim.g.mapleader = " "
vim.g.maplocalleader = " "
map("n", "<space>", "")

map("n", "n", "nzz")
map("n", "N", "Nzz")
map("v", ">", ">gv")
map("v", "<", "<gv")

map("n", "^", "<C-^>")

-- clears search highlight and cmdline
map("n", "<esc>", "<cmd>noh | echo<cr>")

map("n", "<leader>wv", "<C-w>v")
map("n", "<leader>ws", "<C-w>s")

-- toggle quick fix window?
map("n", "<A-q>", "<cmd>cw<cr>")

-- terminal escape
map("t", "<esc>", "<C-\\><C-n>")

-- navigate through wrapped lines
map({ "n", "v" }, "j", "gj")
map({ "n", "v" }, "k", "gk")

-- toggle option with !
map("n", "<leader>wr", "<cmd>set wrap!<cr>")
map("n", "<leader>ke", "<cmd>set sc!<cr>")
map("n", "<leader>ln", "<cmd>set nu! rnu!<cr>")

local function toggle_colorcolumn(val)
	if vim.opt.colorcolumn._value ~= val then
		vim.opt.colorcolumn = val
		return
	end

	vim.opt.colorcolumn = ""
end

map("n", "<leader>co", function()
	toggle_colorcolumn("120")
end)
map("n", "<leader>cO", function()
	toggle_colorcolumn("80")
end)

map("n", "<leader>s", function()
	local directory = vim.fn.expand("~/dotfiles/.config/nvim/lua/")
	local filepath = vim.fn.expand("%:p")

	if not (vim.opt_local.filetype._value == "lua") or not (filepath:sub(1, #directory) == directory) then
		vim.cmd.source()
		return
	end

	local modname = filepath:sub(#directory + 1):gsub("%..-$", ""):gsub("/", ".")

	package.loaded[modname] = nil
	local returns = require(modname)
	if type(returns) == "table" and type(returns.config) == "function" then
		returns.config()
		return
	end
end)
