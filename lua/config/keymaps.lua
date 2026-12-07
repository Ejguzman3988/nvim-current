-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = LazyVim.safe_keymap_set

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -10<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +10<cr>", { desc = "Increase Window Width" })

-- Focus-maximize mode: when enabled, moving to a window maximizes it
-- (<C-h>/<C-l> maximize width, <C-j>/<C-k> maximize height)
local focus_maximize = false

local function nav(dir)
  return function()
    vim.cmd("wincmd " .. dir)
    if not focus_maximize or vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    vim.cmd((dir == "h" or dir == "l") and "wincmd |" or "wincmd _")
  end
end

for _, dir in ipairs({ "h", "j", "k", "l" }) do
  vim.keymap.set("n", "<C-" .. dir .. ">", nav(dir), { desc = "Go to Window (" .. dir .. ")" })
end

Snacks.toggle({
  name = "Focus Maximize",
  get = function()
    return focus_maximize
  end,
  set = function(state)
    focus_maximize = state
    if not state then
      vim.cmd("wincmd =")
    end
  end,
}):map("<leader>fw")
