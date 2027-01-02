vim.g.have_nerd_font = true

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smarttab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

-- [[ Setting options ]]
-- See `:help vim.o`

-- Set highlight on search
vim.o.hlsearch = false
vim.opt.incsearch = true

-- Enable mouse mode
vim.o.mouse = "a"

-- Enable break indent
vim.o.breakindent = true

-- Case insensitive searching UNLESS /C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Decrease update time
vim.o.updatetime = 250

-- Set colorscheme
vim.o.termguicolors = true

-- Set completeopt to have a better completion experience
vim.o.completeopt = "menuone,noselect"

-- define the spell file location and enable built-in spellcheck for TeX/Markdown
vim.opt.spelllang = "en_us"
vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "tex", "plaintex", "markdown" },
	callback = function()
		vim.opt_local.spell = true
	end,
	desc = "Enable built-in spellchecking for TeX and Markdown",
})

-- close quick fix vimtex (open with :copen)
vim.g.vimtex_quickfix_mode = 0

-- settings for Julia: Highlight column 93 to help maintain the 92 character line limit
vim.api.nvim_create_autocmd("FileType", {
	pattern = "julia",
	callback = function()
		vim.opt_local.colorcolumn = "93"
	end,
	desc = "Highlight column 93 for Julia line limit",
})
