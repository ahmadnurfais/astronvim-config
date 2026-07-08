# AstroNvim Configuration

My personal [AstroNvim](https://github.com/AstroNvim/AstroNvim) (v6+) configuration.

It is set up to run as a **named, isolated Neovim configuration** using
`NVIM_APPNAME=astronvim`, so it lives alongside any other Neovim setup (for
example a separate config in `~/.config/nvim`) without conflicting with it.

## Prerequisites

Install these before setting up:

- **Neovim 0.11+** (nightly works too): check with `nvim --version`
- **git**
- **A C compiler** (`gcc` or `clang`) and **make**: needed to build Treesitter parsers
- **ripgrep** and **fd**: used by fuzzy finding / search
- **A [Nerd Font](https://www.nerdfonts.com/)** (recommended, for icons) set in your terminal

Optional, depending on the languages you use:

- **Node.js / npm**, **Python 3**, etc.: many language servers installed via Mason need a runtime

## Installation

1. **Clone this repo into `~/.config/astronvim`:**

   ```sh
   git clone git@github.com:ahmadnurfais/astronvim-config.git ~/.config/astronvim
   ```

   (Use the HTTPS URL `https://github.com/ahmadnurfais/astronvim-config.git`
   instead if you have not set up SSH keys.)

2. **Start Neovim with this config's app name:**

   ```sh
   NVIM_APPNAME=astronvim nvim
   ```

   On the first launch, `lazy.nvim` bootstraps itself and installs every plugin
   automatically. Let it finish, then quit and restart Neovim once.

3. **Check everything is healthy:**

   ```vim
   :checkhealth
   ```

## Recommended: add a shortcut

Because this config uses `NVIM_APPNAME`, you must set that variable every time.
Add an alias to your shell config (`~/.bashrc`, `~/.zshrc`, etc.) so you don't
have to type it:

```sh
alias astronvim='NVIM_APPNAME=astronvim nvim'
```

Reload your shell, then just run `astronvim`.

## Where files live

`NVIM_APPNAME=astronvim` isolates every path this config uses:

| Purpose            | Path                          | Tracked in git? |
| ------------------ | ----------------------------- | --------------- |
| Config (this repo) | `~/.config/astronvim`         | Yes             |
| Plugins / data     | `~/.local/share/astronvim`    | No              |
| State (sessions)   | `~/.local/state/astronvim`    | No              |
| Cache              | `~/.cache/astronvim`          | No              |

Only `~/.config/astronvim` is tracked here. Everything else is downloaded or
generated automatically and can be safely deleted.

## Updating

Inside Neovim:

- `:Lazy update`: update plugins (versions are pinned in `lazy-lock.json`)
- `:AstroUpdate`: update AstroNvim itself
- `:Mason`: manage language servers, formatters, and debuggers

Commit the updated `lazy-lock.json` afterwards to keep the pinned versions in git.

## Clean reinstall

To reset plugins/data without losing your config, delete the generated
directories and restart:

```sh
rm -rf ~/.local/share/astronvim ~/.local/state/astronvim ~/.cache/astronvim
NVIM_APPNAME=astronvim nvim
```

## Customizing

All configuration lives under `lua/`:

- `lua/lazy_setup.lua`: AstroNvim + lazy.nvim bootstrap and options
- `lua/community.lua`: import AstroCommunity plugin packs
- `lua/plugins/`: plugin specs and overrides (astrocore, astrolsp, astroui, mason, treesitter, and more)
- `lua/polish.lua`: plain Lua that runs last

Several files ship with a guard line at the top:

```lua
if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE
```

Remove that line to activate a file, then edit it. See the AstroNvim
[documentation](https://docs.astronvim.com/) for the full configuration reference.

### Learning Vim motions

New to Vim motions? See [`doc/vim-motions-cheatsheet.md`](doc/vim-motions-cheatsheet.md)
for a one-page reference tuned to this setup. For practice, run `:VimBeGood` (a
motion-drilling game installed by this config) for a few minutes a day.

### Adding language support

To add a language server, formatter, linter, debugger, or Treesitter parser, see
[`doc/adding-language-support.md`](doc/adding-language-support.md). In short: add
the tool's `:Mason` package name to `ensure_installed` in `lua/plugins/mason.lua`,
and AstroNvim connects it automatically.
