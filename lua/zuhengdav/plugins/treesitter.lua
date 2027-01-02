return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local parsers = {
				"bash",
				"bibtex",
				"c",
				"diff",
				"html",
				"julia",
				"latex",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"python",
				"query",
				"regex",
				"vim",
				"vimdoc",
			}

			local ts = require("nvim-treesitter")
			local installed = ts.get_installed()
			local to_install = vim.tbl_filter(function(lang)
				return not vim.tbl_contains(installed, lang)
			end, parsers)
			if #to_install > 0 then
				ts.install(to_install)
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
				callback = function(args)
					local ft = vim.bo[args.buf].filetype
					if ft == "" or ft == "tex" or ft == "plaintex" then
						return
					end
					if pcall(vim.treesitter.start, args.buf) then
						if ft ~= "ruby" then
							vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
						end
					end
				end,
			})
		end,
	},
}
