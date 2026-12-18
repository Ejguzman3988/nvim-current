-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
-- snacks.nvim hides an image buffer's picture when it leaves its last window
-- but never un-hides it, so it comes back blank. Re-attach to redraw it.
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = vim.api.nvim_create_augroup("image_redraw", { clear = true }),
  callback = function(e)
    if vim.bo[e.buf].filetype == "image" then
      Snacks.image.buf.attach(e.buf)
    end
  end,
})

-- Programs in :terminal (e.g. Claude Code) copy with OSC 52, which Neovim
-- doesn't forward to tmux/Ghostty. Put the text in "+ ourselves.
vim.api.nvim_create_autocmd("TermRequest", {
  group = vim.api.nvim_create_augroup("term_osc52", { clear = true }),
  callback = function(ev)
    local seq = type(ev.data) == "table" and ev.data.sequence or ev.data
    local b64 = type(seq) == "string" and seq:match("%]52;[^;]*;([%w+/=]+)")
    if b64 then
      local ok, text = pcall(vim.base64.decode, b64)
      if ok then
        vim.fn.setreg("+", text)
      end
    end
  end,
})

-- A swap file left by a Neovim that's gone, with nothing unsaved in it, is
-- just a leftover (a crash, a killed tmux pane): delete it without asking.
vim.api.nvim_create_autocmd("SwapExists", {
  group = vim.api.nvim_create_augroup("stale_swap", { clear = true }),
  callback = function()
    local info = vim.fn.swapinfo(vim.v.swapname)
    local running = info.pid ~= 0 and vim.uv.kill(info.pid, 0) == 0
    if not running and info.dirty == 0 then
      vim.v.swapchoice = "d"
    end
  end,
})

-- Get all available colorschemes
local schemes = vim.fn.getcompletion("", "color")

-- Find the index of the current colorscheme
local function find_current_index()
  local current = vim.g.colors_name
  for i, name in ipairs(schemes) do
    if name == current then
      return i
    end
  end
  return 0 -- fallback if not found
end

-- Create the command to go to the next colorscheme
vim.api.nvim_create_user_command("NextColorscheme", function()
  local index = find_current_index()
  local next_index = (index % #schemes) + 1
  local next_scheme = schemes[next_index]
  vim.cmd.colorscheme(next_scheme)
  print("Switched to colorscheme: " .. next_scheme)
end, {})

-- Also define a command to just show current scheme
vim.api.nvim_create_user_command("CurrentColorscheme", function()
  print("Current colorscheme: " .. (vim.g.colors_name or "none"))
end, {})
