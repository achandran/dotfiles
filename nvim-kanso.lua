return {
  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      background = { light = "pearl", dark = "ink" },
      overrides = function(colors)
        local ui = colors.theme.ui
        local p = colors.palette
        if ui.bg == p.pearlWhite0 then
          local selection = { fg = p.pearlBlack0, bg = p.pearlBlue3 }
          return {
            Cursor = { fg = ui.bg, bg = p.pearlBlue4 },
            Visual = selection,
            Search = { fg = p.pearlBlack0, bg = p.pearlBlue1 },
            CurSearch = selection,
            IncSearch = { link = "CurSearch" },
            PmenuSel = selection,
          }
        end
        local selection = { fg = ui.bg, bg = p.blue3 }
        return {
          Cursor = selection,
          Visual = selection,
          Search = { fg = p.fg, bg = p.altBlue1 },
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
      colorscheme = "kanso",
    },
  },
}
