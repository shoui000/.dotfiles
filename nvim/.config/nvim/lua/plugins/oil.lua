return {
	"stevearc/oil.nvim",
	lazy = false, -- precisa carregar cedo para substituir o netrw ao abrir diretórios (nvim ., :tabnew dir)
	dependencies = { { "echasnovski/mini.icons", opts = {} } },
	keys = {
		{ "<leader>pv", "<cmd>Oil<CR>", desc = "Explorador de arquivos (oil)" },
		{ "-", "<cmd>Oil<CR>", desc = "Abrir diretório pai (oil)" },
	},
	---@module "oil"
	---@type oil.SetupOpts
	opts = {
		default_file_explorer = true,
		columns = { "icon" },
		view_options = {
			show_hidden = true,
		},
	},
}
