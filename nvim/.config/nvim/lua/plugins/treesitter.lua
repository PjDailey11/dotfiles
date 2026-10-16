return {
    'nvim-treesitter/nvim-treesitter',
    branch = "main",
    lazy = false,          -- main branch doesn't support lazy-loading
    build = ":TSUpdate",
    config = function()
	require("nvim-treesitter").install({
	    "lua",
	    "tsx",
	    "typescript",
	    "php",
	    "markdown",
	    "markdown_inline",
	})

	-- .tsx files report filetype "typescriptreact"; map it to the "tsx" parser
	vim.treesitter.language.register("tsx", "typescriptreact")

	vim.api.nvim_create_autocmd("FileType", {
	    pattern = { "lua", "typescript", "typescriptreact", "php", "markdown" },
	    callback = function()
		vim.treesitter.start()
		-- indent module is experimental on main branch but functional
		vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	    end,
	})
    end
}
