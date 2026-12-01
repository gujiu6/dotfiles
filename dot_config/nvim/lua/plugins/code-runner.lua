local runner = require("config.runner")

return {
  {
    "CRAG666/code_runner.nvim",
    main = "code_runner",
    cmd = { "RunCode", "RunFile", "RunClose" },
    keys = {
      {
        "<leader>r",
        function()
          -- 仅运行已配置的普通源文件。
          if vim.bo.buftype ~= "" or not vim.tbl_contains({ "python", "cpp", "rust", "lua" }, vim.bo.filetype) then
            vim.notify("请在 Python、C++、Rust 或 Lua 源文件中使用此快捷键", vim.log.levels.WARN)
            return
          end
          if vim.api.nvim_buf_get_name(0) == "" then
            vim.notify("请先为当前文件指定文件名", vim.log.levels.WARN)
            return
          end

          -- 先保存修改，保存成功后再执行当前文件。
          vim.cmd.update()
          vim.cmd.RunFile()
        end,
        desc = "编译后运行",
      },
    },
    opts = {
      -- 在 Neovim 的终端窗口中显示程序输出。
      mode = "term",
      filetype = {
        -- 切换到源文件目录，再用 Python 3 运行当前脚本。
        python = ("cd $dir && %s ./$fileName"):format(runner.python),
        lua = "cd $dir && lua ./$fileName",
        rust = function()
          -- Cargo 项目交给 Cargo；独立文件编译到 .Output 后运行。
          if vim.fs.root(0, "Cargo.toml") then
            return "cd $dir && cargo run"
          end
          local out = runner.cpp.output_dir .. "/$fileNameWithoutExt"
          return "cd $dir && mkdir -p " .. runner.cpp.output_dir
            .. " && rustc --edition=2024 --crate-name runner ./$fileName -o " .. out
            .. " && ./" .. out
        end,
        -- 用 C++23 编译单个源文件，把可执行文件放进同目录的 .Output，再运行。
        cpp = ("cd $dir && mkdir -p %s && %s ./$fileName %s -o %s/$fileNameWithoutExt && ./%s/$fileNameWithoutExt"):format(
          runner.cpp.output_dir,
          runner.cpp.compiler,
          table.concat(runner.cpp.flags, " "),
          runner.cpp.output_dir,
          runner.cpp.output_dir
        ),
      },
    },
  },
}
