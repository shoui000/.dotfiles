local function nav(i)
	return function()
		require("harpoon"):list():select(i)
	end
end

return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon: adicionar arquivo" },
		{
			"<C-e>",
			function()
				local harpoon = require("harpoon")
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end,
			desc = "Harpoon: menu",
		},
		{ "<A-h>", nav(1), desc = "Harpoon: arquivo 1" },
		{ "<A-t>", nav(2), desc = "Harpoon: arquivo 2" },
		{ "<A-n>", nav(3), desc = "Harpoon: arquivo 3" },
		{ "<A-s>", nav(4), desc = "Harpoon: arquivo 4" },
	},
	config = function()
		require("harpoon"):setup()
	end,
}
