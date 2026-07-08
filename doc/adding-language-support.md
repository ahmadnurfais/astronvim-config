# Adding Language Support

A complete, repeatable guide for adding a new language server, formatter, linter,
debugger, or Treesitter parser to this AstroNvim configuration.

Read this whenever you want your editor to understand a new language. In most
cases the whole job is one line in `lua/plugins/mason.lua`, because AstroNvim
wires the installed tools together automatically. The later sections cover the
cases where you need more than that.

## How the pieces fit together

AstroNvim splits language tooling across a few plugins. Understanding the flow
tells you which file to edit.

| Tool type       | Installed by         | Auto-connected by                        | Where to customize                |
| --------------- | -------------------- | ---------------------------------------- | --------------------------------- |
| Language server | Mason                | `mason-lspconfig` enables it             | `lua/plugins/astrolsp.lua`        |
| Formatter       | Mason                | `mason-null-ls` registers it in none-ls  | `lua/plugins/none-ls.lua`         |
| Linter          | Mason                | `mason-null-ls` registers it in none-ls  | `lua/plugins/none-ls.lua`         |
| Debugger (DAP)  | Mason                | `mason-nvim-dap` registers it            | plugin spec for `nvim-dap`        |
| Treesitter      | `tree-sitter` CLI    | `nvim-treesitter`                        | `lua/plugins/treesitter.lua`      |

The key idea: **Mason installs binaries, and the `mason-*` bridge plugins hook
them into Neovim for you.** You rarely wire anything by hand. The list of what
to install lives in `lua/plugins/mason.lua` under `ensure_installed`.

The load order matters too. `lua/community.lua` is imported before
`lua/plugins/`, so AstroCommunity packs are always processed before your own
overrides. See `lua/lazy_setup.lua`.

## The common case: install a tool

This is 90 percent of the work.

### Step 1. Find the exact Mason package name

Open Neovim and run:

```vim
:Mason
```

Search (press `/`) for the tool. The name shown in `:Mason` is the name you must
use in the config (for example `lua-language-server`, not `lua_ls`). Mason names
and lspconfig names differ, which is a common source of confusion:

- Mason package name: `lua-language-server`, `typescript-language-server`, `json-lsp`
- lspconfig server name: `lua_ls`, `ts_ls`, `jsonls`

Use the **Mason** name in `mason.lua`, and the **lspconfig** name in `astrolsp.lua`.

### Step 2. Add it to `ensure_installed`

Edit `lua/plugins/mason.lua` and add the package name to the grouped list. Keep
the grouping by language and add a short comment for what it is:

```lua
ensure_installed = {
  -- Go
  "gopls",       -- LSP
  "gofumpt",     -- formatter
  "delve",       -- debugger
  -- ... existing entries ...
}
```

### Step 3. Apply and verify

Restart Neovim (or run `:Lazy reload mason-tool-installer.nvim`). Mason installs
missing tools on startup. Then verify:

```vim
:Mason              " confirm the tool shows as installed
:MasonToolsInstall  " force install now if it did not run automatically
:checkhealth mason
```

For most languages, that is all. Open a file of that type and the language server
attaches and formatting works, because the bridge plugins connected everything.

### Step 4. Commit

```sh
git add lua/plugins/mason.lua lazy-lock.json
git commit -m "Add <language> tooling"
git push
```

Installing a tool does not change `lazy-lock.json` (that pins plugins, not Mason
packages), but commit it if a plugin was also updated.

## Customizing a language server

Only needed when the defaults are not enough (custom settings, disabling a
capability, per-project config). Edit `lua/plugins/astrolsp.lua`. Remember to use
the **lspconfig** server name here, not the Mason name.

Pass settings through the `config` table, which is forwarded to `vim.lsp.config`:

```lua
config = {
  -- lspconfig name as the key
  basedpyright = {
    settings = {
      basedpyright = {
        analysis = { typeCheckingMode = "standard" },
      },
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        hint = { enable = true }, -- inlay hints
      },
    },
  },
},
```

Other useful keys in the same file:

- `servers = { "some_server" }` enables a server you installed **without** Mason
  (already on your `PATH`).
- `handlers` overrides how a server is set up. Set one to `false` to stop
  AstroNvim from configuring it, for example `rust_analyzer = false` when a plugin
  like `rustaceanvim` owns it.
- `mappings` adds LSP keymaps that only bind when a server with the required
  capability attaches.

## Customizing formatters and linters

Formatters and linters installed via Mason are registered automatically by
`mason-null-ls`, so a formatter like `prettier` or `shfmt` works as soon as it is
installed. You only edit `lua/plugins/none-ls.lua` when you want to:

- add a source that is not from Mason,
- pass extra arguments to a formatter or linter,
- restrict a source to specific filetypes.

```lua
opts = function(_, opts)
  local null_ls = require "null-ls"
  opts.sources = require("astrocore").list_insert_unique(opts.sources, {
    null_ls.builtins.formatting.prettier.with {
      extra_args = { "--single-quote" },
    },
    null_ls.builtins.diagnostics.markdownlint,
  })
end,
```

Use `list_insert_unique` (not plain assignment) so you add to the existing
sources instead of replacing them.

### Format on save

Global format-on-save is controlled in `lua/plugins/astrolsp.lua` under
`formatting.format_on_save`. It is enabled globally by default. To limit it:

```lua
formatting = {
  format_on_save = {
    enabled = true,
    allow_filetypes = { "lua", "python" }, -- only these
    ignore_filetypes = { "markdown" },     -- never these
  },
  disabled = { "lua_ls" }, -- let stylua format Lua instead of the LSP
},
```

When two tools can format the same filetype (for example `lua_ls` and `stylua`),
add the LSP name to `formatting.disabled` so the dedicated formatter wins.

## Adding a debugger (DAP)

Install the debug adapter through Mason (for example `debugpy`, `delve`,
`js-debug-adapter`). `mason-nvim-dap` registers it automatically. Some languages
need a small adapter plugin (for example `nvim-dap-go`, `nvim-dap-python`); add
those as plugin specs under `lua/plugins/`. Verify with:

```vim
:checkhealth dap
```

## Adding a Treesitter parser

Syntax highlighting, indentation, and text objects come from Treesitter, which is
separate from the LSP. Edit `lua/plugins/treesitter.lua` and add the parser to
`ensure_installed`:

```lua
ensure_installed = {
  "lua",
  "vim",
  "python",
  "typescript",
  "tsx",
  -- add more parsers here
},
```

`auto_install = true` is set, so parsers for opened files are usually installed
on the fly. Listing them makes installs reproducible on a new machine. Manage
parsers manually with `:TSInstall <lang>` and `:TSUpdate`.

## Verifying everything works

- `:Mason` - is the tool installed?
- `:checkhealth lsp` and `:LspInfo` (or `:checkhealth vim.lsp`) - did the server attach?
- `:NullLsInfo` - are the formatters/linters registered as sources?
- `:checkhealth dap` - is the debugger available?
- Save a file - does it format? If not, check `formatting.disabled` and `format_on_save`.

## Worked example: adding Go

1. `:Mason` and confirm the package names: `gopls`, `gofumpt`, `delve`.
2. In `lua/plugins/mason.lua`, add a Go group:

   ```lua
   -- Go
   "gopls",     -- LSP
   "gofumpt",   -- formatter
   "delve",     -- debugger
   ```

3. In `lua/plugins/treesitter.lua`, add `"go"` and `"gomod"` to `ensure_installed`.
4. (Optional) add `nvim-dap-go` as a plugin spec under `lua/plugins/` for Go debugging.
5. Restart Neovim, run `:MasonToolsInstall`, then open a `.go` file and confirm
   `gopls` attaches (`:LspInfo`) and saving formats with `gofumpt`.
6. Commit `mason.lua` and `treesitter.lua`.

## Reference: common tools by language

Mason package names, for quick copy-paste into `ensure_installed`.

| Language     | Language server (Mason)  | Formatter        | Linter        | Debugger          |
| ------------ | ------------------------ | ---------------- | ------------- | ----------------- |
| Lua          | `lua-language-server`    | `stylua`         | `selene`      | -                 |
| JS / TS      | `vtsls`                  | `prettier`       | `eslint-lsp`  | `js-debug-adapter`|
| HTML/CSS/JSON| `html-lsp`, `css-lsp`, `json-lsp` | `prettier` | -           | -                 |
| Python       | `basedpyright`           | `ruff`           | `ruff`        | `debugpy`         |
| Markdown     | `marksman`               | `prettier`       | `markdownlint`| -                 |
| Shell        | `bash-language-server`   | `shfmt`          | `shellcheck`  | -                 |
| Go           | `gopls`                  | `gofumpt`        | -             | `delve`           |
| Rust         | `rust-analyzer`          | `rustfmt`        | -             | `codelldb`        |
| C / C++      | `clangd`                 | `clang-format`   | -             | `codelldb`        |
| YAML         | `yaml-language-server`   | `prettier`       | -             | -                 |
| Docker       | `dockerfile-language-server` | -            | `hadolint`    | -                 |
