return {
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    init = function()
      vim.opt.background = "dark"
    end,
    opts = {
      theme = "ink",
      background = { light = "ink", dark = "ink" },
      overrides = function(colors)
        local ui = colors.theme.ui
        local accent = colors.palette.blue3
        local selection = { fg = ui.bg, bg = accent }
        return {
          Cursor = selection,
          Visual = selection,
          Search = { fg = "#C5C9C7", bg = "#223249" },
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
      colorscheme = "kanso-ink",
    },
  },
}
