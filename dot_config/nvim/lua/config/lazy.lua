-- 加载 LazyVim 的默认插件，再读取 lua/plugins 下的自定义配置。
require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "plugins" },
    -- 读取按语言拆分的语法高亮和语言服务器配置。
    { import = "plugins.languages" },
  },
  defaults = {
    -- 自定义插件默认在启动时加载。LazyVim 的内置插件各自声明加载时机。
    lazy = false,
    -- 跟踪插件仓库的提交，lazy-lock.json 记录已安装的版本。
    version = false,
  },
  -- 安装插件期间优先使用 tokyonight，必要时回退到 habamax。
  install = { colorscheme = { "tokyonight", "habamax" } },
  -- 定期检查插件更新，关闭更新提醒。
  checker = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      -- 跳过列表中的 Neovim 内置运行时插件。
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
