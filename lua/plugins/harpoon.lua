-- Harpoon: pin a small set of files and jump between them instantly.
--
-- Workflow: open a file you keep coming back to, press <Leader>a to pin it, then
-- hop to your pinned files with <Leader>1 through <Leader>4 no matter where you
-- are. <Leader>H opens the list so you can reorder or remove entries. Think of it
-- as a handful of always-available bookmarks for the files you are actively
-- working on, which beats fuzzy-finding the same 3 files over and over.

---@type LazySpec
return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  -- listing keys here lazy-loads harpoon the first time you press one of them
  keys = {
    { "<Leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon add file" },
    {
      "<Leader>H",
      function()
        local harpoon = require "harpoon"
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end,
      desc = "Harpoon quick menu",
    },
    { "<Leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon to file 1" },
    { "<Leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon to file 2" },
    { "<Leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon to file 3" },
    { "<Leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon to file 4" },
  },
  opts = {},
  config = function(_, opts) require("harpoon"):setup(opts) end,
}
