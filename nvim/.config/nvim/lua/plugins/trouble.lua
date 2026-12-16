return {
	"folke/trouble.nvim",
	cmd = "Trouble",
	opts = {},
	keys = {
		{ "<leader>tt", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnósticos (workspace)" },
		{ "<leader>tb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Diagnósticos (buffer)" },
		{ "<leader>ts", "<cmd>Trouble symbols toggle focus=false<CR>", desc = "Símbolos" },
		{ "<leader>tl", "<cmd>Trouble lsp toggle focus=false win.position=right<CR>", desc = "LSP: definições/referências" },
		{ "<leader>tq", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix" },
	},
}
