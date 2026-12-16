vim.g.mapleader = " "

local map = vim.keymap.set

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Mover seleção para baixo" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Mover seleção para cima" })

map("n", "J", "mzJ`z", { desc = "Juntar linhas mantendo o cursor" })
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- greatest remap ever
map("x", "<leader>p", [["_dP]], { desc = "Colar sem sobrescrever o registro" })

-- next greatest remap ever : asbjornHaland
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copiar para o clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Copiar linha para o clipboard" })

map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Apagar sem afetar registros" })

-- This is going to get me cancelled
map("i", "<C-c>", "<Esc>")

map("n", "Q", "<nop>")

map("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Próximo item do quickfix" })
map("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Item anterior do quickfix" })
map("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Próximo item da loclist" })
map("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Item anterior da loclist" })

map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Substituir palavra sob o cursor" })
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Tornar arquivo executável" })

map("n", "<leader>vpp", function()
	local config = vim.fn.stdpath("config")
	vim.cmd.tabnew(vim.fn.fnameescape(config))
	vim.cmd.tcd(vim.fn.fnameescape(config))
end, { desc = "Abrir config do nvim" })

map("n", "<leader><leader>", "<cmd>so<CR>", { desc = "Source do arquivo atual" })
