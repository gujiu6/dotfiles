-- JSON、JSONC、YAML 和 TOML 使用各自的解析器和语言服务器。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "json", "json5", "yaml", "toml" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { jsonls = {}, yamlls = {}, taplo = {} } } },
}
