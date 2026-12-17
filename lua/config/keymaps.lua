-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = LazyVim.safe_keymap_set

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -10<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +10<cr>", { desc = "Increase Window Width" })

-- Focus-maximize mode: when enabled, moving to a window grows it to 70%
-- (<C-h>/<C-l> resize width, <C-j>/<C-k> resize height)
local focus_maximize = false
local focus_ratio = 0.7

-- With no window that way, move to the tmux pane there (see tmux.conf)
local tmux_dirs = { h = { "left", "L" }, j = { "bottom", "D" }, k = { "top", "U" }, l = { "right", "R" } }

local function tmux_nav(dir)
  local pane = vim.env.TMUX_PANE
  local edge, flag = unpack(tmux_dirs[dir])
  local select = ("select-pane -t %s -%s"):format(pane, flag)
  vim.system({ "tmux", "if-shell", "-F", "-t", pane, "#{pane_at_" .. edge .. "}", "", select })
end

local function nav(dir)
  return function()
    local win = vim.api.nvim_get_current_win()
    vim.cmd("wincmd " .. dir)
    if vim.env.TMUX_PANE and vim.api.nvim_get_current_win() == win then
      tmux_nav(dir)
    end
    if not focus_maximize or vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    if dir == "h" or dir == "l" then
      vim.api.nvim_win_set_width(0, math.floor(vim.o.columns * focus_ratio))
    else
      vim.api.nvim_win_set_height(0, math.floor((vim.o.lines - vim.o.cmdheight) * focus_ratio))
    end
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
