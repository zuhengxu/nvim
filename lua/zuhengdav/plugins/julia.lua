return {
	{
		"JuliaEditorSupport/julia-vim",
		lazy = false,
		config = function()
			vim.g.latex_to_unicode_tab = "on"
			vim.g.latex_to_unicode_auto = 0
		end,
	},
	{
		--formatter
		"kdheepak/JuliaFormatter.vim",
		ft = "julia",
		config = function()
			-- Normal mode mapping
			vim.keymap.set(
				"n",
				"<localleader>fj",
				":JuliaFormatterFormat<CR>",
				{ noremap = true, silent = true, desc = "Format Julia file" }
			)
			-- Visual mode mapping
			vim.keymap.set(
				"v",
				"<localleader>fj",
				":JuliaFormatterFormat<CR>",
				{ noremap = true, silent = true, desc = "Format Julia selection" }
			)
		end,
	},
}
