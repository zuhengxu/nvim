-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Free <leader>l for VimTeX (<Space>ll, <Space>lv, ...) and move Lazy UI to <leader>L
pcall(vim.keymap.del, "n", "<leader>l")
map("n", "<leader>L", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Clear search highlight
map("n", "//", "<cmd>nohlsearch<cr>", { desc = "Clear Search Highlight" })

-- Keep cursor centered during jumps and line joins
map("n", "J", "mzJ`z", { desc = "Join Line (Keep Cursor)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down Centered" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up Centered" })
map("n", "n", "nzzzv", { desc = "Next Search Result Centered" })
map("n", "N", "Nzzzv", { desc = "Prev Search Result Centered" })

-- Clipboard & black-hole helpers
map("x", "<leader>p", [["_dP]], { desc = "Paste Without Yanking" })
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to System Clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank Line to System Clipboard" })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete to Black Hole" })

-- Insert / terminal / misc ergonomics
map("i", "<C-c>", "<Esc>", { desc = "Exit Insert Mode" })
map("n", "Q", "<nop>", { desc = "Disable Ex Mode" })
map("t", [[<C-\>]], [[<C-\><C-n>]], { desc = "Exit Terminal Mode" })
map("n", "<leader>x", "<cmd>!chmod +x %<cr>", { silent = true, desc = "Make Current File Executable" })
