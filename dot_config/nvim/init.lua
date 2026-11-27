-- 先准备插件管理器，再加载 LazyVim 和自定义插件。
require("config.lazy-bootstrap")
require("config.lazy")

-- 读取 Neovide 的图形界面设置。
require("config.neovide")
