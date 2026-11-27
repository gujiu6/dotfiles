local runner = require("config.runner")

return {
  {
    "FrancescoDerme/tuna.nvim",
    -- 由 Tuna 自己延迟加载内部模块，启动后可直接使用 :Tuna。
    lazy = false,
    main = "tuna",
    opts = {
      -- 使用与 Code Runner 相同的编译选项和输出目录，样例仍由 Tuna 管理。
      compile_command = {
        cpp = {
          exec = runner.python,
          -- 创建输出目录，再用参数列表调用编译器，兼容带空格的文件名。
          args = vim.list_extend({
            "-c",
            [[
import os
import sys
os.makedirs(sys.argv[1], exist_ok=True)
os.execvp(sys.argv[2], sys.argv[2:])
]],
            runner.cpp.output_dir,
            runner.cpp.compiler,
            "./$(FNAME)",
          }, vim.list_extend(vim.deepcopy(runner.cpp.flags), { "-o", runner.cpp.output_dir .. "/$(FNOEXT)" })),
        },
      },
      run_command = {
        cpp = { exec = "./" .. runner.cpp.output_dir .. "/$(FNOEXT)" },
        python = { exec = runner.python, args = { "./$(FNAME)" } },
      },
      -- 将下载和手动添加的样例放入题解旁的 .tuna 子目录。
      testcases_directory = ".tuna",
      scaffold = {
        templates = {
          -- 优先使用自己的题解模板。扩展名由题解语言决定。
          solution = {
            "~/Project/Problem/Tem/template.$(FEXT)",
            vim.fn.stdpath("config") .. "/tuna/scaffolds/$(ROLE).$(FEXT)",
          },
          -- 生成器、暴力解和其他辅助文件仍从常规目录查找模板。
          ["*"] = vim.fn.stdpath("config") .. "/tuna/scaffolds/$(ROLE).$(FEXT)",
        },
      },
    },
    config = function(_, opts)
      require("tuna").setup(opts)

      -- Tuna 没有配置项可跳过持续监听的单题类型选择。
      -- 只在这个菜单中自动选择完整题目，保留保存路径和其他确认。
      local widgets = require("tuna.ui.widgets")
      local menu = widgets.menu
      widgets.menu = function(items, title, on_choice, ...)
        if type(title) == "string" and title:match("^downloaded '")
          and vim.deep_equal(items, { "store the testcases only", "store the full problem", "stop" })
        then
          return on_choice(2)
        end
        return menu(items, title, on_choice, ...)
      end
    end,
    keys = {
      -- Tuna 的快捷键统一使用 Space + t 作为前缀。
      { "<leader>tt", "<cmd>Tuna<cr>", desc = "打开 Tuna 菜单" },
      { "<leader>tr", "<cmd>Tuna run<cr>", desc = "运行题目测试用例" },
      { "<leader>ta", "<cmd>Tuna testcase add<cr>", desc = "添加自定义测试用例" },
      -- 下载功能由浏览器的 Competitive Companion 扩展发送题目。
      {
        "<leader>td",
        function()
          -- 读取 Tuna 的实际监听状态，兼容从命令行启动或停止监听。
          local download = require("tuna.problem.download")
          if download.is_downloading() then
            vim.cmd("Tuna download stop")
          else
            vim.cmd("Tuna download persistently")
          end
        end,
        desc = "开启或停止题目下载监听",
      },
      { "<leader>tc", "<cmd>Tuna download contest<cr>", desc = "下载整场比赛" },
      -- 对拍使用题目目录下的生成器和暴力解；提交使用配置好的命令行工具。
      { "<leader>tu", "<cmd>Tuna run stress<cr>", desc = "对拍" },
      { "<leader>ts", "<cmd>Tuna submit<cr>", desc = "提交题解" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      -- 在快捷键提示中显示 Tuna 分组名称。
      spec = { { "<leader>t", group = "Tuna" } },
    },
  },
}
