return {
	{
		"JuliaEditorSupport/julia-vim",
		lazy = false, -- ftdetect/julia.vim calls LaTeXtoUnicode#Refresh() on BufEnter
		init = function()
			vim.g.latex_to_unicode_tab = "on"
			vim.g.latex_to_unicode_auto = 0
		end,
	},
}
