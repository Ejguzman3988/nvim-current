-- Claude runs in Neovim's terminal, not straight in tmux. With TMUX set it
-- wraps its clipboard (OSC 52) copies for tmux, which Neovim's terminal
-- can't read and prints as text. Unset, it sends plain OSC 52, which the
-- TermRequest autocmd in autocmds.lua puts in the "+ register.
return {
  {
    "coder/claudecode.nvim",
    opts = {
      env = { TMUX = "", TERM_PROGRAM = "" },
    },
  },
}
