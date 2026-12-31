-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  -- stylua: ignore
  init = function()
    require("external_file_refresh").setup()
  end,
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        autoread = true,
        -- line numbers: hybrid (relative + absolute)
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        spell = false, -- sets vim.opt.spell
        wrap = false, -- sets vim.opt.wrap

        mouse = "a", -- enable mouse in all modes
        showmode = false, -- statusline already shows the mode
        breakindent = true, -- keep indent on wrapped lines
        undofile = true, -- persistent undo history across sessions

        -- searching: case-insensitive unless the query has a capital
        ignorecase = true,
        smartcase = true,

        updatetime = 250, -- faster CursorHold / swap write
        timeoutlen = 300, -- quicker mapped-sequence timeout (which-key)

        -- new splits open to the right and below
        splitright = true,
        splitbelow = true,

        -- show whitespace
        list = true,
        listchars = { tab = "» ", trail = "·", nbsp = "␣" },

        inccommand = "split", -- live preview of :substitute
        cursorline = true, -- highlight the current line
        scrolloff = 10, -- keep 10 lines of context around the cursor
        confirm = true, -- prompt to save instead of failing on quit

        -- WSL2: share the Windows clipboard so yank/paste crosses over
        clipboard = "unnamedplus",
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- open the Vim motions cheat sheet in a vertical split
        ["<Leader>?"] = {
          function() vim.cmd("vsplit " .. vim.fn.stdpath "config" .. "/doc/vim-motions-cheatsheet.md") end,
          desc = "Vim motions cheat sheet",
        },

        -- navigate buffer tabs
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,
      },
    },
  },
}
