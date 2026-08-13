return {
	'stevearc/conform.nvim',
	opts = {
		formatters_by_ft = {
			lua = { 'stylua' },
			javascript = { 'prettier' },
			javascriptreact = { 'prettier' },
			typescript = { 'prettier' },
			typescriptreact = { 'prettier' },
			css = { 'prettier' },
			scss = { 'prettier' },
			html = { 'prettier' },
			json = { 'prettier' },
			jsonc = { 'prettier' },
			yaml = { 'prettier' },
			markdown = { 'prettier' },
			python = { 'black' },
			go = { 'gofmt' },
			rust = { 'rustfmt' },
			sh = { 'shfmt' },
		},
		format_on_save = {
			lsp_format = 'fallback',
			timeout_ms = 2000,
		},
	},
}
