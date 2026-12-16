return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"mason-org/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		config = function()
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
				callback = function(event)
					local function map(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
					end

					-- K (hover), [d/]d (diagnósticos), grn, gra, grr, gri e <C-s> já são nativos
					map("n", "gd", vim.lsp.buf.definition, "Ir para definição")
					map("n", "<leader>vws", vim.lsp.buf.workspace_symbol, "Símbolos do workspace")
					map("n", "<leader>vd", vim.diagnostic.open_float, "Diagnóstico da linha")
					map("n", "<leader>vca", vim.lsp.buf.code_action, "Code action")
					map("n", "<leader>vrr", vim.lsp.buf.references, "Referências")
					map("n", "<leader>vrn", vim.lsp.buf.rename, "Renomear símbolo")
					map("i", "<C-h>", vim.lsp.buf.signature_help, "Assinatura")
				end,
			})

			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
					},
				},
			})

			-- Habilita automaticamente (vim.lsp.enable) os servidores instalados pelo mason
			require("mason-lspconfig").setup()
		end,
	},

	{
		"saghen/blink.cmp",
		version = "1.*",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = { "rafamadriz/friendly-snippets" },
		---@module "blink.cmp"
		---@type blink.cmp.Config
		opts = {
			-- preset default: <C-n>/<C-p> navegar, <C-y> aceitar, <C-space> abrir, <C-e> fechar
			keymap = { preset = "default" },
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 300 },
			},
			signature = { enabled = true },
			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
				},
			},
		},
	},

	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
}
