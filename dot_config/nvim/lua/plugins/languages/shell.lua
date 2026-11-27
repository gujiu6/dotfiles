-- Shell 脚本使用 Bash 解析器高亮，Bash Language Server 提供补全和诊断。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "bash" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { bashls = {} } } },
}
