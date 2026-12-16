local M = {}

local template = [[
---
tags:
	- {{cursor}}
created: {{date}}
---

# {{title}}

]]

--- Retorna o diretório de notas ou nil (com aviso) se $ANOTACOES não estiver definida
local function dir_notas()
	local anotacoes = vim.env.ANOTACOES
	if not anotacoes or anotacoes == "" then
		vim.notify("ANOTACOES não está definida", vim.log.levels.ERROR)
		return nil
	end
	return anotacoes
end

--- Abre um caminho em nova tab com o cwd da tab no diretório de notas
local function abrir_em_tab(caminho, anotacoes)
	vim.cmd.tabnew(vim.fn.fnameescape(caminho))
	vim.cmd.tcd(vim.fn.fnameescape(anotacoes))
end

--- "Minha Nota/Legal" -> "minha-nota-legal"
local function slug(nome)
	return (vim.trim(nome):lower():gsub("[/\\]", "-"):gsub("%s+", "-"))
end

function M.nota()
	vim.ui.input({ prompt = "Nome da nota: " }, function(nome)
		if not nome or vim.trim(nome) == "" then
			return
		end

		local anotacoes = dir_notas()
		if not anotacoes then
			return
		end

		local data = os.date("%Y-%m-%d")
		local inbox = vim.fs.joinpath(anotacoes, "inbox")
		vim.fn.mkdir(inbox, "p")
		local arquivo = vim.fs.joinpath(inbox, data .. "-" .. slug(nome) .. ".md")

		local novo = not vim.uv.fs_stat(arquivo)

		abrir_em_tab(arquivo, anotacoes)

		-- Não sobrescreve notas existentes
		if not novo then
			return
		end

		-- Preenche o template
		local t = template
			:gsub("{{title}}", function() return vim.trim(nome) end)
			:gsub("{{date}}", function() return data end)

		local linhas = vim.split(t, "\n")
		local cursor_linha = nil

		for i, linha in ipairs(linhas) do
			if linha:find("{{cursor}}", 1, true) then
				linhas[i] = linha:gsub("{{cursor}}", "")
				cursor_linha = i
				break
			end
		end

		vim.api.nvim_buf_set_lines(0, 0, -1, false, linhas)

		if cursor_linha then
			vim.api.nvim_win_set_cursor(0, { cursor_linha, 0 })
			vim.cmd("startinsert!")
		end
	end)
end

function M.setup()
	vim.api.nvim_create_user_command("Nota", M.nota, {})

	vim.keymap.set("n", "<leader>nw", M.nota, { desc = "Nova nota" })

	vim.keymap.set("n", "<leader>nn", function()
		local anotacoes = dir_notas()
		if anotacoes then
			abrir_em_tab(anotacoes, anotacoes)
		end
	end, { desc = "Abrir pasta de notas" })

	vim.keymap.set("n", "<leader>nrg", function()
		local anotacoes = dir_notas()
		if not anotacoes then
			return
		end

		abrir_em_tab(anotacoes, anotacoes)
		require("telescope.builtin").live_grep({
			cwd = anotacoes,
			glob_pattern = "*.md",
		})
	end, { desc = "Pesquisar dentre as notas" })
end

return M
