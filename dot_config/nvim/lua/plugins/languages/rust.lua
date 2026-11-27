-- Rust 使用 rust-analyzer 提供 Cargo 项目的补全、跳转和诊断。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "rust" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { rust_analyzer = {} } } },
}
