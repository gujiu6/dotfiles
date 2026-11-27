-- 在插件管理器启动前加载，用来添加或覆盖编辑器选项。
-- 例如可通过 vim.opt 设置行号、缩进等选项。

-- 保存文件时关闭自动格式化，保留语言服务器的诊断、补全和跳转。
vim.g.autoformat = false

-- 默认以 4 个空格表示一级缩进，按 Tab 时插入空格。
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- 左侧始终显示实际行号，光标行只高亮正文区域。
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorlineopt = "line"
