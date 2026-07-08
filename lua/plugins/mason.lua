-- Customize Mason
--
-- This is the single list of tools Mason installs. AstroNvim wires the rest up
-- automatically: mason-lspconfig enables installed language servers, mason-null-ls
-- registers installed formatters/linters as none-ls sources, and mason-nvim-dap
-- registers installed debuggers. So in most cases just add the tool name here.
--
-- Names must match what `:Mason` shows. See `doc/adding-language-support.md` for
-- the full workflow when adding a new language.

---@type LazySpec
return {
  -- use mason-tool-installer for automatically installing Mason packages
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- overrides `require("mason-tool-installer").setup(...)`
    opts = {
      -- Make sure to use the names found in `:Mason`
      ensure_installed = {
        -- Lua
        "lua-language-server", -- LSP
        "stylua", -- formatter

        -- Web (JS / TS / JSX / HTML / CSS / JSON)
        "vtsls", -- TypeScript / JavaScript LSP
        "html-lsp", -- HTML LSP
        "css-lsp", -- CSS LSP
        "json-lsp", -- JSON LSP
        "eslint-lsp", -- ESLint LSP (linting via LSP)
        "prettier", -- formatter

        -- Python
        "basedpyright", -- LSP
        "ruff", -- linter + formatter
        "debugpy", -- debugger

        -- Markdown
        "marksman", -- LSP
        "markdownlint", -- linter

        -- Shell
        "bash-language-server", -- LSP
        "shfmt", -- formatter

        -- Misc tooling
        "tree-sitter-cli", -- build Treesitter parsers
      },
    },
  },
}
