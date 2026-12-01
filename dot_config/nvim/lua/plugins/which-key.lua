return {
  {
    "folke/which-key.nvim",
    opts = {
      spec = {
        -- 内置规则优先为子项挑选图标；未匹配的子项继承最近的前缀图标。
        { "<leader>", mode = { "n", "x" }, icon = "󰌌" },
        { "<leader><tab>", icon = "󰓩" },
        { "<leader>b", icon = "󰈔" },
        { "<leader>c", icon = "󰅩" },
        { "<leader>d", icon = "󰃤" },
        { "<leader>f", icon = "󰱼" },
        { "<leader>g", icon = "󰊢" },
        { "<leader>q", icon = "󰈆" },
        { "<leader>s", icon = "󰍉" },
        { "<leader>u", icon = "󰍹" },
        { "<leader>w", icon = "󰖲" },
        { "<leader>x", icon = "󰒡" },
        { "<leader>a", mode = { "n", "x" }, group = "ai", icon = "󰚩" },
        { "<leader>ap", icon = "󰏘" },
        { "<leader>am", icon = "󰧑" },
        { "<leader>ac", icon = "󰭹" },
        { "<leader>ae", mode = "x", icon = "󰏫" },
        { "<leader>an", icon = "󰐕" },
        { "<leader>r", icon = "󰐊" },
        { "<leader>y", icon = "󰉋" },
      },
    },
  },
}
