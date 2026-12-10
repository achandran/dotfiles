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
        local highlights = {
          Cursor = { fg = ui.bg, bg = accent },
          Visual = { fg = ui.bg, bg = accent },
          CurSearch = { fg = ui.bg, bg = accent },
          IncSearch = { link = "CurSearch" },
        }
        if ui.bg == colors.palette.pearlWhite0 then
          local selection = { fg = "#000000", bg = colors.palette.pearlTeal2 }
          highlights.Visual = selection
          highlights.CurSearch = selection
          highlights.PmenuSel = selection
        end
        return highlights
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
