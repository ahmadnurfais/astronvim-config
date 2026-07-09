-- Neo-tree tweaks.
--
-- By default the file tree labels its root with the full absolute path
-- (for example /home/akara/Programming/project). This trims the root label to
-- just the last directory name (project), which is less noisy since the root is
-- almost always your project folder. Child nodes are unaffected.

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    opts.filesystem = opts.filesystem or {}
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
