-- C 和 C++ 使用 Tree-sitter 高亮，并复用系统已安装的 clangd。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "c", "cpp" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { clangd = { mason = false } } } },
}
