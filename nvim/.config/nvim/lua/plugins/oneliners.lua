return {
    { --SSH
	'ojroques/vim-oscyank',
    },
    { --Git
	'tpope/vim-fugitive',
    },
    { --CSS
	'brenoprata10/nvim-highlight-colors',
	config = function()
	    require('nvim-highlight-colors').setup({})
	end
    }, 
}
