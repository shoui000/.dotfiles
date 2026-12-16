return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	cmd = "Telescope",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	keys = {
		{ "<leader>pf", function() require("telescope.builtin").find_files() end, desc = "Buscar arquivos" },
		{ "<leader>pb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
		{ "<C-p>", function() require("telescope.builtin").git_files() end, desc = "Arquivos do git" },
		{
			"<leader>ps",
			function()
				require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
			end,
			desc = "Grep",
		},
		{ "<leader>vh", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
		{ "<leader>vk", function() require("telescope.builtin").keymaps() end, desc = "Keymaps" },
	},
	config = function()
		local telescope = require("telescope")
		telescope.setup({
			defaults = {
				file_ignore_patterns = { ".git/", ".cache", "%.o", "%.a", "%.out", "%.class",
					"%.pdf", "%.mkv", "%.mp4", "%.zip" },
			},
		})
		telescope.load_extension("fzf")
	end,
}
