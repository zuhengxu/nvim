return {
		{
			"catppuccin/nvim",
			lazy = false,
			name = "catppuccin",
			priority = 1000,
			config = function()
				require("catppuccin").setup({
					dim_inactive = {
						enabled = false,
						shade = "dark",
						percentage = 0.15,
					},
				})
				vim.cmd.colorscheme("catppuccin")
			end,
		},


}
