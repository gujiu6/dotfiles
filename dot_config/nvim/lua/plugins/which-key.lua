return {
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        -- Space + a 是 AI 快捷键前缀，在提示菜单中显示为 ai。
        { "<leader>a", group = "ai" },
      },
    },
  },
}
