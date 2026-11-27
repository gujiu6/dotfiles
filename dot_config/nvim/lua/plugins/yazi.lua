return {
  {
    "mikavilpas/yazi.nvim",
    version = "*",
    cmd = "Yazi",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      -- 在普通模式下按 Space + y，从当前文件的位置打开 Yazi。
      { "<leader>y", "<cmd>Yazi<cr>", desc = "打开 Yazi 文件管理器" },
    },
    opts = {
      -- 通过快捷键或命令打开 Yazi，保留现有的目录打开方式。
      open_for_directories = false,
    },
  },
}
