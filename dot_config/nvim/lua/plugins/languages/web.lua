-- 为 HTML、CSS、JavaScript 和 TypeScript 配置高亮和语言服务，包含 JSX 和 TSX。
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "html", "css", "javascript", "typescript", "tsx" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { html = {}, cssls = {}, ts_ls = {} } } },
}
