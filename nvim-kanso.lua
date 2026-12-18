return {
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    init = function()
      vim.opt.background = "light"
    end,
    opts = {
      theme = "pearl",
      background = { light = "pearl", dark = "pearl" },
      overrides = function(colors)
        local ui = colors.theme.ui
        local accent = colors.palette.pearlBlue4
        local selection = { fg = "#000000", bg = colors.palette.pearlTeal2 }
        return {
          Cursor = { fg = ui.bg, bg = accent },
          Visual = selection,
          Search = { fg = "#22262D", bg = "#C4CBDC" },
          CurSearch = selection,
          IncSearch = { link = "CurSearch" },
          PmenuSel = selection,
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanso-pearl",
    },
  },
}
