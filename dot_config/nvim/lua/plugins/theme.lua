return {
  -- 使用 Dracula 自带的配色，包括默认注释颜色。
  { "Mofiqul/dracula.nvim" },
  {
    "LazyVim/LazyVim",
    -- 终端 Neovim 和 Neovide 共用同一个默认配色主题。
    opts = { colorscheme = "dracula" },
  },
}
