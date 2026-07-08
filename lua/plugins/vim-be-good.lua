-- vim-be-good: a practice game for drilling Vim motions.
--
-- It opens a scratch buffer with small, repeating challenges (delete this line,
-- jump to this word, use ciw here, hjkl to the target, etc.) and scores you.
-- It is purely for training muscle memory; it does not touch your real files.
--
-- Start it with `:VimBeGood`, pick a game from the menu, and practice. Quit with
-- the usual `:q`. Spend 5 to 10 minutes a day here and motions become automatic.

---@type LazySpec
return {
  "ThePrimeagen/vim-be-good",
  cmd = "VimBeGood", -- lazy-load only when you run the command
}
