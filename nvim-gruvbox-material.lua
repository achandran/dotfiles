return {
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 1000,
    init = function()
      vim.opt.background = "dark"
      vim.g.gruvbox_material_background = "medium"
      vim.g.gruvbox_material_foreground = "material"
      vim.g.gruvbox_material_cursor = "green"

      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "gruvbox-material",
        callback = function()
          vim.api.nvim_set_hl(0, "Visual", { fg = "#000000", bg = "#A9B665" })
          vim.api.nvim_set_hl(0, "Search", { fg = "#D4BE98", bg = "#34381B" })
          vim.api.nvim_set_hl(0, "CurSearch", { fg = "#282828", bg = "#A9B665" })
          vim.api.nvim_set_hl(0, "IncSearch", { link = "CurSearch" })
        end,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox-material",
    },
  },
}
