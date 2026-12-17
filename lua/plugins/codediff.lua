-- VS Code-style git diff: <leader>gv opens the changed files (new ones too)
-- with side-by-side diffs. In the view: q closes, g? lists its keys.
return {
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "Git Diff View (CodeDiff)" },
    },
  },
}
