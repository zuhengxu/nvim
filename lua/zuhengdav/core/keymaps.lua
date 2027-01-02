-- [[ Basic Keymaps ]]
-- Set <space> as the leader key
-- NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Prevent <Space> from moving cursor in normal/visual mode
map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Free <leader>l for VimTeX (<Space>ll, <Space>lv, ...) and put Lazy UI on <leader>L
map("n", "<leader>L", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Clear search highlight
map("n", "//", "<cmd>nohlsearch<cr>", { desc = "Clear Search Highlight" })

-- Better vertical movement on wrapped lines
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Move selected lines up/down in visual mode
map("v", "<C-j>", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
map("v", "<C-k>", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })

-- Keep cursor centered during jumps and line joins
map("n", "J", "mzJ`z", { desc = "Join Line (Keep Cursor)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down Centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up Centered" })
map("n", "n", "nzzzv", { desc = "Next Search Result Centered" })
map("n", "N", "Nzzzv", { desc = "Prev Search Result Centered" })

-- Clipboard & black-hole helpers (aligned with omarchy)
map("x", "<leader>p", [["_dP]], { desc = "Paste Without Yanking" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to System Clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank Line to System Clipboard" })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete to Black Hole" })

-- Quickfix & location list navigation
map("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Next Quickfix Item" })
map("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Prev Quickfix Item" })
map("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Next Location List Item" })
map("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Prev Location List Item" })

-- Insert / terminal / file helpers
map("i", "<C-c>", "<Esc>", { desc = "Exit Insert Mode" })
map("n", "Q", "<nop>", { desc = "Disable Ex Mode" })
map("t", [[<C-\>]], [[<C-\><C-n>]], { desc = "Exit Terminal Mode" })
map("n", "<leader>rw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "[R]eplace [W]ord in File" })
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make Current File Executable" })

-- Todo-comments navigation
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next Todo Comment" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous Todo Comment" })

-- [[ Basic Autocommands ]]
-- Highlight when yanking text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})
