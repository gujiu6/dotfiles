-- 在 VeryLazy 事件触发时加载，用 vim.keymap.set 添加或覆盖快捷键。

-- 移除 LazyVim 的手动格式化快捷键。
vim.keymap.del({ "n", "x" }, "<leader>cf")

-- Ctrl 加反引号键切换项目根目录终端，按住 Shift 则切换当前工作目录终端。
local terminal_modes = { "n", "t" }
vim.keymap.set(terminal_modes, "<C-`>", function()
  Snacks.terminal.focus(nil, { cwd = LazyVim.root() })
end, { desc = "切换项目根目录终端" })

-- 不同界面可能把 Shift+反引号报告为带 Shift 的反引号或波浪号。
for _, key in ipairs({ "<C-S-`>", "<C-S-~>", "<C-~>" }) do
  vim.keymap.set(terminal_modes, key, function()
    Snacks.terminal.focus(nil, { cwd = vim.fn.getcwd() })
  end, { desc = "切换当前目录终端" })
end

-- 部分终端把 Ctrl+/ 发送为 Ctrl+_，两种按键编码都支持。
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
  vim.keymap.del("t", key)
  vim.keymap.set("n", key, "gcc", { remap = true, desc = "切换当前行注释" })
  vim.keymap.set("x", key, "gc", { remap = true, desc = "切换选区注释" })
end

-- 在可视模式（含 Shift+V 行选择）下用 Tab 缩进、Shift+Tab 反缩进。
-- 缩进后执行 gv 重新选中刚才的行，这样可以连续按 Tab 多次加深缩进。
vim.keymap.set("x", "<Tab>", ">gv", { desc = "缩进选中的行" })
vim.keymap.set("x", "<S-Tab>", "<gv", { desc = "取消选中行的缩进" })

-- 仅在普通模式绑定撤销和重做，保留插入模式下 Ctrl+Y 的补全确认功能。
vim.keymap.set("n", "<C-z>", "u", { desc = "撤销" })
vim.keymap.set("n", "<C-y>", "<C-r>", { desc = "重做" })

-- 复用 LazyVim 的 Alt+K/J 移行：插入模式移动当前行，可视模式移动选中行并保留选区。
vim.keymap.set({ "n", "i", "x" }, "<A-Up>", "<A-k>", { remap = true, desc = "向上移动行" })
vim.keymap.set({ "n", "i", "x" }, "<A-Down>", "<A-j>", { remap = true, desc = "向下移动行" })
