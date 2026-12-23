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
        local p = colors.palette
        local accent = p.pearlBlue4
        local selection = { fg = p.pearlBlack0, bg = p.pearlBlue3 }
        return {
          Cursor = { fg = ui.bg, bg = accent },
          Visual = selection,
          Search = { fg = p.pearlBlack0, bg = p.pearlBlue1 },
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
