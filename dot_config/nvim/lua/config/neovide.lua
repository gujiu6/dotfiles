-- 从终端 Neovim 打开独立的 Neovide 窗口，并传入当前文件。
if not vim.g.neovide then
  vim.api.nvim_create_user_command("Neovide", function()
    if vim.fn.executable("neovide") ~= 1 then
      vim.notify("找不到 neovide 可执行文件。", vim.log.levels.ERROR)
      return
    end

    local args = { "neovide" }
    local file = vim.api.nvim_buf_get_name(0)
    if vim.bo.buftype == "" and file ~= "" then
      table.insert(args, file)
    end

    -- 让窗口独立运行，退出终端 Neovim 时仍可继续编辑。
    vim.fn.jobstart(args, { cwd = vim.fn.getcwd(), detach = true })
  end, { desc = "在 Neovide 中打开当前文件" })
  return
end

-- 使用已安装的等宽 Nerd Font 显示 LazyVim 图标，字号保留为 14 pt。
vim.opt.guifont = "JetBrainsMono Nerd Font Mono:h14"

-- 使用默认缩放比例和不透明窗口背景。
vim.g.neovide_scale_factor = 1.0
vim.g.neovide_opacity = 1.0

-- 关闭窗口时，如果有未保存的更改，先询问是否退出。
vim.g.neovide_confirm_quit = true

-- 启用系统输入法，支持中文等需要输入法的文字。
vim.g.neovide_input_ime = true

-- 与 Ghostty 使用相同的字体快捷键，每次调整 1 pt，Ctrl+0 恢复默认缩放。
local modes = { "n", "i", "x", "t" }
local function change_font_size(step)
  local scale = vim.g.neovide_scale_factor
  vim.g.neovide_scale_factor = math.max(0.5, math.min(3, scale + step / 14))
end

for _, key in ipairs({ "<C-=>", "<C-+>" }) do
  vim.keymap.set(modes, key, function()
    change_font_size(1)
  end, { desc = "放大 Neovide 字体" })
end
vim.keymap.set(modes, "<C-->", function()
  change_font_size(-1)
end, { desc = "缩小 Neovide 字体" })
vim.keymap.set(modes, "<C-0>", function()
  vim.g.neovide_scale_factor = 1
end, { desc = "重置 Neovide 字体大小" })
