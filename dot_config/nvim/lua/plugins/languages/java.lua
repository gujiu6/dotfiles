-- Java 使用 JDT LS 提供补全、诊断和项目索引。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "java" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { jdtls = {} } } },
}
