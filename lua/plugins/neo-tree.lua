-- Neo-tree tweaks.
--
-- 1. Root label: by default the tree labels its root with the full absolute path
--    (for example /home/akara/Programming/project). This trims it to just the
--    last directory name (project). Child nodes are unaffected.
--
-- 2. Hidden items: by default dotfiles and git-ignored files are filtered out
--    (the "N hidden items" line). Setting `visible = true` shows them all the
--    time but dimmed, so they stay accessible while still reading as hidden.
--    Press `H` inside the tree to toggle this filtering on and off at runtime.

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    opts.filesystem = opts.filesystem or {}

    -- show filtered (hidden) items dimmed instead of hiding them entirely
    opts.filesystem.filtered_items = opts.filesystem.filtered_items or {}
    opts.filesystem.filtered_items.visible = true

    opts.filesystem.components = opts.filesystem.components or {}
    -- override the built-in "name" component for the filesystem source
    opts.filesystem.components.name = function(config, node, state)
      local result = require("neo-tree.sources.common.components").name(config, node, state)
      -- depth 1 is the root node; show only its basename
      if node:get_depth() == 1 then
        local tail = vim.fn.fnamemodify(node.path or node.name, ":t")
        if tail ~= "" then result.text = tail end
      end
      return result
    end
  end,
}
