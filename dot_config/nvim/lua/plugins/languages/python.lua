-- Python 使用 Pyright 提供类型检查、补全和跳转。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "python" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { pyright = {} } } },
}
