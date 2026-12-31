return {
  {
    "jpalardy/vim-slime",
    ft = { "julia", "python", "r", "markdown" },
    init = function()
      vim.g.slime_target = "tmux"
      vim.g.slime_default_config = { socket_name = "default", target_pane = "{bottom-right}" }
      vim.g.slime_bracketed_paste = 1
    end,
  },
}
