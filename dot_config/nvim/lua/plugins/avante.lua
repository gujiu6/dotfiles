return {
  {
    "avante-corp/avante.nvim",
    main = "avante",
    version = false,
    build = "make",
    dependencies = {
      "MunifTanjim/nui.nvim",
      { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
    },
    cmd = { "Avante", "AvanteAsk", "AvanteChat", "AvanteEdit", "AvanteChatNew" },
    opts = {
      -- 通过 ACP 使用 Codex，沿用现有的 Codex 工作流。
      provider = "codex",
      -- 图形启动时也能找到用户目录中的 Codex ACP 适配器。
      acp_providers = {
        codex = {
          command = vim.fn.expand("~/.local/bin/codex-acp"),
          -- 桌面启动时也为 ACP 提供用户目录中的 Node.js。
          env = { PATH = vim.fn.expand("~/.local/bin") .. ":" .. vim.env.PATH },
        },
      },
      providers = {
        -- 密钥从环境变量读取，本文件只记录变量名。
        deepseek = { model = "deepseek-flash", api_key_name = "DEEPSEEK_API_KEY" },
      },
      behaviour = {
        -- 由用户配置统一管理 Space + a 下的 AI 快捷键。
        auto_set_keymaps = false,
      },
      -- 右侧面板保持紧凑，宽度为编辑器的四分之一。
      windows = { width = 25 },
    },
    config = function(_, opts)
      -- 从桌面启动的 Neovide 可能没有继承 Fish 导出的变量。
      if not vim.env.DEEPSEEK_API_KEY or vim.env.DEEPSEEK_API_KEY == "" then
        local result = vim.system({ "/bin/fish", "-lc", 'printenv DEEPSEEK_API_KEY' }, { text = true }):wait(2000)
        if result.code == 0 then
          local key = vim.trim(result.stdout or "")
          if key ~= "" then vim.env.DEEPSEEK_API_KEY = key end
        end
      end
      require("config.avante-acp").setup(opts.acp_providers.codex.command)
      require("avante").setup(opts)
    end,
    keys = {
      {
        "<leader>ap",
        function()
          -- 用同一个按键在已配置的两个提供商之间切换。
          local current = require("avante.config").provider
          require("avante.api").switch_provider(current == "codex" and "deepseek" or "codex")
        end,
        desc = "切换 Codex / DeepSeek",
      },
      {
        "<leader>am",
        function()
          -- Codex 使用 ACP 会话的模型列表，DeepSeek 使用 API 模型列表。
          local api = require("avante.api")
          if api.is_acp_provider() then
            api.select_acp_model()
          else
            api.select_model()
          end
        end,
        desc = "选择当前提供商的模型",
      },
      -- 通过同一个快捷键打开或关闭对话面板。
      { "<leader>ac", "<cmd>Avante toggle<cr>", desc = "切换 Avante 对话面板" },
      { "<leader>ae", "<cmd>AvanteEdit<cr>", mode = "x", desc = "用 Avante 编辑选区" },
      { "<leader>an", "<cmd>AvanteChatNew<cr>", desc = "新建 Avante 对话" },
    },
  },
}
