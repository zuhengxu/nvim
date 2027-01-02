return {
	{
		"lervag/vimtex",
		lazy = false, -- we don't want to lazy load VimTeX
		init = function()
			vim.g.vimtex_view_method = "sioyek"
			vim.g.vimtex_compiler_progname = "latexmk"
			vim.g.vimtex_compiler_latexmk_engines = { ["_"] = "-xelatex" }
			vim.g.vimtex_quickfix_mode = 0
			vim.g.vimtex_version_check = 0
		end,
	},
}
