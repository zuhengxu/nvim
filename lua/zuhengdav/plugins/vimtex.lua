return {
	{
		"lervag/vimtex",
		lazy = false, -- we don't want to lazy load VimTeX
		init = function()
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_view_general_viewer = "zathura"
			vim.g.vimtex_compiler_progname = "latexmk"
			vim.g.vimtex_compiler_latexmk_engines = { ["_"] = "-xelatex" }
			vim.g.vimtex_version_check = 0
		end,
	},
}
