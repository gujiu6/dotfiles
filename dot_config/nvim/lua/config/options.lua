-- 在插件管理器启动前加载，用来添加或覆盖编辑器选项。
-- 例如可通过 vim.opt 设置行号、缩进等选项。

-- 保存文件时关闭自动格式化，保留语言服务器的诊断、补全和跳转。
vim.g.autoformat = false

-- 默认以 2 个空格表示一级缩进，按 Tab 时插入空格。
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- 左侧始终显示实际行号，光标行只高亮正文区域。
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorlineopt = "line"

-- 长行随窗口宽度折行显示，续行保留原行缩进。
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

-- 普通、可视和插入模式下，左右方向键可以跨过行首和行尾。
vim.o.whichwrap = "b,s,<,>,[,]"
