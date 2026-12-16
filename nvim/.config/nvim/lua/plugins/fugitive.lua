return {
	"tpope/vim-fugitive",
	cmd = { "Git", "G", "Gdiffsplit", "Gread", "Gwrite", "Gvdiffsplit" },
	keys = {
		{ "<leader>gs", "<cmd>Git<CR>", desc = "Git status (fugitive)" },
	},
}
