return {
	'folke/trouble.nvim',
	dependencies = { 'nvim-tree/nvim-web-devicons' },
	config = function()
		vim.keymap.set('n', '<leader>xx', vim.cmd.Trouble, { desc = 'Toggle diagnostics list' })
	end
}
