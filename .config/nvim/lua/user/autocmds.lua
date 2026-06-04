local autocmd = vim.api.nvim_create_autocmd

-- press enter after comment
autocmd("BufWinEnter", {
	command = "set formatoptions-=cro",
})

-- auto resize splits
autocmd("VimResized", {
	command = "tabdo wincmd =",
})

-- highlight copied text
autocmd("TextYankPost", {
	callback = function()
		vim.highlight.hl_op({ higroup = "IncSearch", timeout = 100 })
	end,
})

vim.api.nvim_create_augroup("StupidWindow", { clear = true })
function vim.api.stupid_window(ft, special)
	autocmd({ "FileType" }, {
		pattern = ft,
		group = "StupidWindow",
		callback = function()
			vim.opt_local.buflisted = true
			vim.keymap.set("n", "q", special or "<cmd>close<cr>", { silent = true, buffer = true })
			vim.keymap.set("n", "<esc>", special or "<cmd>close<cr>", { silent = true, buffer = true })
		end,
	})
end
