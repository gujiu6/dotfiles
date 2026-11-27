-- 在 VeryLazy 事件触发时加载，用 vim.api.nvim_create_autocmd 注册自动命令。
-- LazyVim 的默认自动命令组以 lazyvim_ 开头，可以按组名删除。

-- 加载普通文件的自动保存规则。
require("config.autosave")
