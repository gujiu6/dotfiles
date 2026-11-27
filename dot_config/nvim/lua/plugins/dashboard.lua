return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        -- 首页只显示标题和指定的六个入口。
        sections = { { section = "header" }, { section = "keys", gap = 1, padding = 1 } },
        preset = {
          -- 沿用 LazyVim 原标题的六行块状字和描边。
          header = [[
 ██████╗ ██╗   ██╗     ██╗██╗██╗   ██╗
██╔════╝ ██║   ██║     ██║██║██║   ██║
██║  ███╗██║   ██║     ██║██║██║   ██║
██║   ██║██║   ██║██   ██║██║██║   ██║
╚██████╔╝╚██████╔╝╚█████╔╝██║╚██████╔╝
 ╚═════╝  ╚═════╝  ╚════╝ ╚═╝ ╚═════╝
]],
          -- 保留各入口的 LazyVim 默认操作和快捷键。
          keys = {
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            {
              icon = " ",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
    },
  },
}
