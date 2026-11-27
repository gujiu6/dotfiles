-- Go 使用 gopls，并为模块和工作区配置文件启用高亮。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "go", "gomod", "gosum", "gowork" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { gopls = {} } } },
}
