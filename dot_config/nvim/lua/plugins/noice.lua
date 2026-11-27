return {
  {
    "folke/noice.nvim",
    -- Neovide 已接管外部命令行界面，避免 Noice 重复接管导致启动报错。
    -- 终端 Neovim 继续使用 Noice，插件也会保留在本地。
    cond = function()
      return not vim.g.neovide
    end,
  },
}
