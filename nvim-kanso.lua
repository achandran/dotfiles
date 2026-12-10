return {
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      background = { light = "pearl", dark = "ink" },
      overrides = function(colors)
        local ui = colors.theme.ui
        local accent = colors.theme.syn.fun
        return {
          Cursor = { fg = ui.bg, bg = accent },
          Visual = { fg = ui.bg, bg = accent },
          CurSearch = { fg = ui.bg, bg = accent },
          IncSearch = { link = "CurSearch" },
        }
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanso",
    },
  },
}
