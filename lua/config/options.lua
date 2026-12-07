-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.scrolloff = 15
if vim.fn.exists("&scrolloffpad") == 1 then
  vim.o.scrolloffpad = 15 -- check :help 'scrolloffpad' for valid values
end
vim.g.lazyvim_eslint_auto_format = true

-- LSP Server to use for Ruby.
-- Set to "solargraph" to use solargraph instead of ruby_lsp.
vim.g.lazyvim_ruby_lsp = "solargraph"
vim.g.lazyvim_ruby_formatter = "rubocop"

vim.g.lazyvim_ts_lsp = "vtsls"
