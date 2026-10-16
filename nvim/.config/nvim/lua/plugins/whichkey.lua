return {
	'folke/which-key.nvim',
	event = 'VeryLazy',
	opts = {
		spec = {
			{ "<leader>f", group = "Find" },
			{ "<leader>h", group = "Git Hunk" },
			{ "<leader>d", group = "Debug" },
			{ "<leader>q", group = "Session" },
		},
	}
}
