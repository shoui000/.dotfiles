-- Setup lazy.nvim

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
	install = {
		missing = true,
		colorscheme = { "vague" },
	},
	change_detection = {
		notify = false,
	},
	performance = {
		rtp = {
			-- netrw é substituído pelo oil.nvim
			disabled_plugins = { "netrwPlugin", "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
		},
	},
})
