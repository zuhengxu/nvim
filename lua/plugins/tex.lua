return {
  {
    "lervag/vimtex",
    init = function()
      -- Use zathura_simple on Wayland (avoids X11 xdotool requirement)
      vim.g.vimtex_view_method = vim.env.WAYLAND_DISPLAY and "zathura_simple" or "zathura"
      vim.g.vimtex_view_general_viewer = "zathura"
      vim.g.vimtex_compiler_progname = "latexmk"
      vim.g.vimtex_compiler_latexmk_engines = { ["_"] = "-xelatex" }
      vim.g.vimtex_quickfix_mode = 0
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        texlab = {
          settings = {
            texlab = {
              bibtexFormatter = "texlab",
              build = {
                args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f" },
                executable = "latexmk",
                forwardSearchAfter = false,
                onSave = false,
              },
              chktex = {
                onEdit = false,
                onOpenAndSave = false,
              },
              diagnosticsDelay = 300,
              formatterLineLength = 80,
              latexFormatter = "latexindent",
              latexindent = {
                modifyLineBreaks = false,
              },
            },
          },
        },
      },
    },
  },
}
