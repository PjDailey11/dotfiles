return {
	{
		'mason-org/mason.nvim',
		opts = {},
	},
	{
		'mason-org/mason-lspconfig.nvim',
		dependencies = { 'mason-org/mason.nvim' },
		opts = {
			automatic_enable = false,
			-- LSP servers only -- ensure_installed here validates against the
			-- lspconfig name mapping, plain tools (formatters etc) go through
			-- mason-tool-installer below instead.
			ensure_installed = {
				'lua_ls', 'cssls', 'phpactor', 'ts_ls', 'zls',
				'rust_analyzer', 'clangd', 'c3_lsp', 'serve_d', 'jsonls',
				'hls', 'gopls', 'jdtls', 'html', 'tailwindcss',
				'pyright', 'eslint', 'bashls', 'yamlls',
				-- nixd intentionally absent: not in mason's registry,
				-- install manually (AUR: `paru -S nixd`)
			},
		},
	},
	{
		'WhoIsSethDaniel/mason-tool-installer.nvim',
		dependencies = { 'mason-org/mason.nvim' },
		opts = {
			ensure_installed = { 'stylua', 'prettier', 'black', 'shfmt', 'debugpy', 'delve' },
			-- gofmt/rustfmt intentionally absent: bundled with go/rust toolchains already
		},
	},
}
