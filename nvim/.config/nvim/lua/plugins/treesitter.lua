local parsers = {
	"go", "javascript", "typescript", "tsx", "c", "python", "lua", "vim", "vimdoc",
	"query", "markdown", "markdown_inline", "html", "css", "json", "yaml", "bash", "latex",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.install(parsers)

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
			callback = function(ev)
				local lang = vim.treesitter.language.get_lang(ev.match)
				if not lang then
					return
				end

				-- Instala sob demanda parsers que ainda não existem (equivalente ao antigo auto_install)
				if not vim.tbl_contains(ts.get_installed(), lang)
					and vim.tbl_contains(ts.get_available(), lang) then
					ts.install(lang):await(function()
						if vim.api.nvim_buf_is_valid(ev.buf) then
							pcall(vim.treesitter.start, ev.buf, lang)
						end
					end)
					return
				end

				if pcall(vim.treesitter.start, ev.buf, lang) then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
