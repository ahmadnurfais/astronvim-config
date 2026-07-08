-- Customize Treesitter
-- --------------------
-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      highlight = true, -- enable/disable treesitter based highlighting
      indent = true, -- enable/disable treesitter based indentation
      auto_install = true, -- enable/disable automatic installation of detected languages
      ensure_installed = {
        -- editor / config essentials
        "lua",
        "luadoc",
        "vim",
        "vimdoc",
        "query",

        -- Web (JS / TS / JSX / HTML / CSS / JSON)
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "json",

        -- Python
        "python",

        -- Markdown
        "markdown",
        "markdown_inline",

        -- Shell
        "bash",
      },
    },
  },
}
