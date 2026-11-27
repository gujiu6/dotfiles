return {
  -- 停用 LazyVim 的专用格式化插件。
  { "stevearc/conform.nvim", enabled = false },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      -- 取消默认格式化工具的自动安装，保留其他语言工具。
      opts.ensure_installed = vim.tbl_filter(function(tool)
        return tool ~= "stylua" and tool ~= "shfmt"
      end, opts.ensure_installed or {})
    end,
  },
}
