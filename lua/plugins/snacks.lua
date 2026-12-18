-- In split terminals (like the Claude terminal), <C-h/j/k/l> leave terminal
-- mode and then run the normal-mode <C-h/j/k/l> from keymaps.lua, so the
-- Focus Maximize toggle works from the terminal too.
local function term_nav(dir)
  return function(self)
    local key = "<C-" .. dir .. ">"
    if self:is_floating() then
      -- floating terminals (e.g. lazygit) keep getting the key, as before
      vim.api.nvim_feedkeys(vim.keycode(key), "n", false)
      return
    end
    -- <C-\><C-n> leaves terminal mode; "m" lets keymaps.lua's mapping run
    vim.api.nvim_feedkeys(vim.keycode("<C-\\><C-n>" .. key), "m", false)
  end
end

return {
  {
    "folke/snacks.nvim",
    opts = {
      -- Show image files, and images in markdown/html/tsx, inside Neovim
      -- (Ghostty via tmux passthrough; ImageMagick converts non-PNGs)
      image = { enabled = true },
      picker = {
        hidden = true, -- for hidden files
        ignored = true, -- for .gitignore files
      },
      terminal = {
        win = {
          keys = {
            nav_h = { "<C-h>", term_nav("h"), desc = "Go to Left Window", mode = "t" },
            nav_j = { "<C-j>", term_nav("j"), desc = "Go to Lower Window", mode = "t" },
            nav_k = { "<C-k>", term_nav("k"), desc = "Go to Upper Window", mode = "t" },
            nav_l = { "<C-l>", term_nav("l"), desc = "Go to Right Window", mode = "t" },
          },
        },
      },
    },
  },
}
