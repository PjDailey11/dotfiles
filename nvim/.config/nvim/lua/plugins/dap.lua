return {
	{
		'mfussenegger/nvim-dap',
		dependencies = {
			'rcarriga/nvim-dap-ui',
			'nvim-neotest/nvim-nio',
			'mfussenegger/nvim-dap-python',
			'leoluz/nvim-dap-go',
		},
		config = function()
			local dap = require('dap')
			local dapui = require('dapui')

			dapui.setup()
			require('dap-python').setup('debugpy')
			require('dap-go').setup()

			dap.listeners.after.event_initialized['dapui_config'] = function() dapui.open() end
			dap.listeners.before.event_terminated['dapui_config'] = function() dapui.close() end
			dap.listeners.before.event_exited['dapui_config'] = function() dapui.close() end

			vim.keymap.set('n', '<F5>', dap.continue, { desc = 'DAP continue' })
			vim.keymap.set('n', '<F10>', dap.step_over, { desc = 'DAP step over' })
			vim.keymap.set('n', '<F11>', dap.step_into, { desc = 'DAP step into' })
			vim.keymap.set('n', '<F12>', dap.step_out, { desc = 'DAP step out' })
			vim.keymap.set('n', '<leader>b', dap.toggle_breakpoint, { desc = 'Toggle breakpoint' })
			vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = 'Toggle DAP UI' })
		end
	},
}
