vim.diagnostic.config({
	virtual_text = { spacing = 4, prefix = '●' },
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = '',
			[vim.diagnostic.severity.WARN] = '',
			[vim.diagnostic.severity.INFO] = '',
			[vim.diagnostic.severity.HINT] = '',
		},
	},
	float = { border = 'rounded', source = true },
})

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('user-lsp-attach', { clear = true }),
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end

		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
		end

		map('n', 'K', vim.lsp.buf.hover, 'LSP hover')
		map('n', 'gd', vim.lsp.buf.definition, 'Goto definition')
		map('n', 'gD', vim.lsp.buf.declaration, 'Goto declaration')
		map('n', 'gi', vim.lsp.buf.implementation, 'Goto implementation')
		map('n', 'gr', vim.lsp.buf.references, 'Goto references')
		map('n', '<leader>D', vim.lsp.buf.type_definition, 'Type definition')
		map('n', '<leader>rn', vim.lsp.buf.rename, 'Rename')
		map({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, 'Code action')

		if client:supports_method('textDocument/documentHighlight') then
			local hl_group = vim.api.nvim_create_augroup('user-lsp-highlight-' .. bufnr, { clear = true })
			vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
				buffer = bufnr, group = hl_group, callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
				buffer = bufnr, group = hl_group, callback = vim.lsp.buf.clear_references,
			})
		end
	end,
})

-- pcall guard: on a fresh install blink.cmp may not be on disk yet during this
-- file's first-ever require (lazy.nvim's `{ import = "plugins" }` requires every
-- lua/plugins/*.lua file during spec collection, before any plugin actually
-- loads). Falls back to plain default capabilities, self-heals after
-- :Lazy sync + restart.
local ok, blink = pcall(require, 'blink.cmp')
local capabilities = ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

vim.lsp.config('lua_ls', {
	cmd = { 'lua-language-server' },
	filetypes = { 'lua' },
	root_markers = { '.luarc.json', '.luarc.jsonc', '.git' },
	capabilities = capabilities,
	settings = {
		Lua = {
			diagnostics = { globals = { 'vim' } },
			workspace = { checkThirdParty = false },
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config('cssls', {
	cmd = { 'vscode-css-language-server', '--stdio' },
	filetypes = { 'css', 'scss', 'less' },
	root_markers = { 'package.json', '.git' },
	capabilities = capabilities,
	init_options = { provideFormatter = true },
})

vim.lsp.config('phpactor', {
	cmd = { 'phpactor', 'language-server' },
	filetypes = { 'php' },
	root_markers = { 'composer.json', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('ts_ls', {
	cmd = { 'typescript-language-server', '--stdio' },
	filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
	root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('zls', {
	cmd = { 'zls' },
	filetypes = { 'zig', 'zir' },
	root_markers = { 'build.zig', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('nixd', {
	cmd = { 'nixd' },
	filetypes = { 'nix' },
	root_markers = { 'flake.nix', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('rust_analyzer', {
	cmd = { 'rust-analyzer' },
	filetypes = { 'rust' },
	root_markers = { 'Cargo.toml', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('clangd', {
	cmd = { 'clangd' },
	filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
	root_markers = { 'compile_commands.json', 'compile_flags.txt', '.clangd', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('c3_lsp', {
	cmd = { 'c3lsp' },
	filetypes = { 'c3', 'c3i' },
	root_markers = { 'project.json', 'manifest.json', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('serve_d', {
	cmd = { 'serve-d' },
	filetypes = { 'd' },
	root_markers = { 'dub.json', 'dub.sdl', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('jsonls', {
	cmd = { 'vscode-json-language-server', '--stdio' },
	filetypes = { 'json', 'jsonc' },
	root_markers = { '.git' },
	capabilities = capabilities,
	init_options = { provideFormatter = true },
})

vim.lsp.config('hls', {
	cmd = { 'haskell-language-server-wrapper', '--lsp' },
	filetypes = { 'haskell', 'lhaskell' },
	root_markers = { 'hie.yaml', 'stack.yaml', 'cabal.project', 'package.yaml', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('gopls', {
	cmd = { 'gopls' },
	filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
	root_markers = { 'go.work', 'go.mod', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('html', {
	cmd = { 'vscode-html-language-server', '--stdio' },
	filetypes = { 'html' },
	root_markers = { 'package.json', '.git' },
	capabilities = capabilities,
	init_options = { provideFormatter = true },
})

vim.lsp.config('tailwindcss', {
	cmd = { 'tailwindcss-language-server', '--stdio' },
	filetypes = { 'html', 'css', 'scss', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
	root_markers = {
		'tailwind.config.js', 'tailwind.config.ts', 'tailwind.config.cjs',
		'tailwind.config.mjs', 'postcss.config.js', 'package.json', '.git',
	},
	capabilities = capabilities,
})

vim.lsp.config('pyright', {
	cmd = { 'pyright-langserver', '--stdio' },
	filetypes = { 'python' },
	root_markers = { 'pyrightconfig.json', 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', '.git' },
	capabilities = capabilities,
})

vim.lsp.config('eslint', {
	cmd = { 'vscode-eslint-language-server', '--stdio' },
	filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
	root_markers = {
		'eslint.config.js', 'eslint.config.mjs', 'eslint.config.cjs',
		'.eslintrc', '.eslintrc.js', '.eslintrc.json', 'package.json', '.git',
	},
	capabilities = capabilities,
	-- vscode-eslint-language-server reads workspaceFolder from these settings;
	-- missing it gives `"path" argument must be of type string`.
	settings = {
		validate = 'on',
		useESLintClass = false,
		experimental = { useFlatConfig = false },
		codeActionOnSave = { enable = false, mode = 'all' },
		format = false,
		quiet = false,
		onIgnoredFiles = 'off',
		rulesCustomizations = {},
		run = 'onType',
		problems = { shortenToSingleLine = false },
		nodePath = '',
		workingDirectory = { mode = 'location' },
	},
	before_init = function(_, config)
		local root = config.root_dir
		if root then
			config.settings.workspaceFolder = {
				uri = vim.uri_from_fname(root),
				name = vim.fn.fnamemodify(root, ':t'),
			}
		end
	end,
})

vim.lsp.config('bashls', {
	cmd = { 'bash-language-server', 'start' },
	filetypes = { 'bash', 'sh' },
	root_markers = { '.git' },
	capabilities = capabilities,
})

vim.lsp.config('yamlls', {
	cmd = { 'yaml-language-server', '--stdio' },
	filetypes = { 'yaml', 'yaml.docker-compose', 'yaml.gitlab' },
	root_markers = { '.git' },
	capabilities = capabilities,
	settings = { yaml = { format = { enable = true } } },
})

-- jdtls intentionally not configured here — see ftplugin/java.lua, needs a
-- per-project workspace dir the generic enable-loop can't provide.

for name in pairs(vim.lsp.config._configs) do
	if name ~= '*' then
		vim.lsp.enable(name)
	end
end

return {}
