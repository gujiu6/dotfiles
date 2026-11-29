-- 离开插入模式、停顿、切换缓冲区或失焦时自动保存普通文件。
vim.api.nvim_create_autocmd({ "InsertLeave", "CursorHold", "BufLeave", "FocusLost" }, {
  group = vim.api.nvim_create_augroup("UserAutoSave", { clear = true }),
  desc = "自动保存有改动的普通文件",
  callback = function(event)
    local buf = event.buf
    local opts = vim.bo[buf]
    local name = vim.api.nvim_buf_get_name(buf)
    -- 跳过未命名、只读和特殊缓冲区。
    if not opts.modified or not opts.modifiable or opts.readonly or opts.buftype ~= ""
      or name == "" or name:match("^%a[%w+.-]*://")
    then
      return
    end
    vim.api.nvim_buf_call(buf, function()
      vim.cmd("silent update")
    end)
  end,
})
