local root_markers = { '.git', 'mvnw', 'gradlew', 'pom.xml', 'build.gradle', 'build.gradle.kts' }
local root_dir = vim.fs.root(0, root_markers)
if not root_dir then return end

local project_name = vim.fn.fnamemodify(root_dir, ':p:h:t')
local workspace_dir = vim.fn.stdpath('cache') .. '/jdtls-workspace/' .. project_name

local ok, blink = pcall(require, 'blink.cmp')
local capabilities = ok and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

require('jdtls').start_or_attach({
	cmd = { 'jdtls', '-data', workspace_dir },
	root_dir = root_dir,
	capabilities = capabilities,
})
