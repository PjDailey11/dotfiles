return {
	'mistweaverco/kulala.nvim',
	ft = { 'http', 'rest' },
	config = function()
		require('kulala').setup()
		vim.keymap.set('n', '<leader>rs', require('kulala').run, { desc = 'Send HTTP request' })
	end
}
