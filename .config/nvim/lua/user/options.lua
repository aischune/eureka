local o = vim.opt

o.termguicolors = true
o.laststatus = 3
o.showtabline = 0
o.showmode = false
o.showcmd = false
o.fillchars = { eob = " " }
o.shortmess:append("cI")

o.number = true
o.relativenumber = true
o.numberwidth = 4

o.smartindent = true
o.expandtab = false
o.shiftwidth = 4
o.tabstop = 4
o.softtabstop = 4

o.hlsearch = true
o.ignorecase = true
o.smartcase = true

-- o.guicursor = "a:block" -- line cursor begone
o.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20" -- t:block-blinkon500-blinkoff500-TermCursor is ugly
o.ruler = false
o.cursorline = true
o.cursorlineopt = "both"
o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true

o.timeoutlen = 400
o.updatetime = 100

o.pumheight = 10
o.scrolloff = 8
o.sidescrolloff = 8
o.linebreak = true
o.breakindent = true
o.wrap = true
o.whichwrap:append("<>[]hl")
o.iskeyword:append("-")

o.mouse = "a" -- hold shift to disable mouse functionality
o.undofile = true
o.completeopt = { "menuone", "noselect" }
o.clipboard = "unnamedplus" -- backup for 'user.clipboard' this is really slow

-- win32yank (for wsl) is quite low in unnamedplus' spaghetti checks
-- therefore, this costs a lot of time during neovim's startup
-- but if you set the global clipboard as below,
-- clipboard.vim doesnt have to do its highly unoptimised checking
-- if you aren't in wsl, just comment it for the unnecessary check
-- always fastest if you manually set your clipboard

-- (results may vary)
-- BEFORE (nvim --startuptime)
-- 174.310  128.356  128.356: sourcing $VIMRUNTIME/autoload/provider/clipboard.vim

-- AFTER  (nvim --startuptime)
-- 046.024  000.130  000.130: sourcing $VIMRUNTIME/autoload/provider/clipboard.vim

if vim.fn.has("wsl") == 1 then
	vim.g.clipboard = {
		name = "win32yank-wsl",
		copy = {
			["+"] = "win32yank.exe -i --crlf",
			["*"] = "win32yank.exe -i --crlf",
		},
		paste = {
			["+"] = "win32yank.exe -o --lf",
			["*"] = "win32yank.exe -o --lf",
		},
		cache_enable = 0,
	}
end

-- yknow the random black screen you get before entering a python file?
-- yea, well thats because neovim is looking for the python provider.
-- setting this means it doesnt have to look for it anymore
-- (similar to the cliipboard load time issue)
-- P.S: also make sure you have pynvim
vim.g.python3_host_prog = "/usr/sbin/python3"
