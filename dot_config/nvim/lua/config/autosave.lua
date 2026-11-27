local group = vim.api.nvim_create_augroup("UserAutoSave", { clear = true })

vim.api.nvim_create_autocmd({ "InsertLeave", "CursorHold", "BufLeave", "FocusLost" }, {
  group = group,
  desc = "自动保存有改动的普通文件",
  callback = function(event)
    local buf = event.buf
    local opts = vim.bo[buf]
    local name = vim.api.nvim_buf_get_name(buf)

    -- 跳过未命名、只读、不可编辑及终端等特殊缓冲区。
    if not opts.modified or not opts.modifiable or opts.readonly or opts.buftype ~= ""
      or name == "" or name:match("^%a[%w+.-]*://")
    then
      return
    end

    -- 保存触发事件的文件。update 只写有改动的文件，并保留正常的写入检查。
    vim.api.nvim_buf_call(buf, function()
      vim.cmd("silent update")
    end)
  end,
})
