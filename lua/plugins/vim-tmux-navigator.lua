return {
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<C-Left>", "<cmd>TmuxNavigateLeft<cr>", desc = "Window/Tmux: Navigate Left" },
      { "<C-Down>", "<cmd>TmuxNavigateDown<cr>", desc = "Window/Tmux: Navigate Down" },
      { "<C-Up>", "<cmd>TmuxNavigateUp<cr>", desc = "Window/Tmux: Navigate Up" },
      { "<C-Right>", "<cmd>TmuxNavigateRight<cr>", desc = "Window/Tmux: Navigate Right" },
    },
  },
}
