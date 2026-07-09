# Vim Motions Cheat Sheet

A one-page reference for learning Vim motions, tuned for this AstroNvim setup.
Start with the "Daily core" section. Ignore the rest until the core is automatic.

The whole idea in one sentence: **you press a verb, then a noun.** `d` (delete) +
`w` (word) = `dw`. `c` (change) + `iw` (inner word) = `ciw`. Learn a few verbs and
a few nouns and they multiply into everything.

## Modes

| Key            | Does                                              |
| -------------- | ------------------------------------------------- |
| `i`            | Insert before cursor                              |
| `a`            | Insert after cursor (append)                      |
| `I` / `A`      | Insert at line start / end                        |
| `o` / `O`      | Open new line below / above and insert            |
| `v` / `V`      | Visual (character) / Visual line select           |
| `Ctrl-v`       | Visual block (column) select                      |
| `Esc`, `jk`, `jj` | Back to Normal mode (`jk`/`jj` are mapped in this setup) |

You spend most time in **Normal** mode. Insert only to type, then `Esc` out.

## Daily core (learn these first)

### Move

| Key         | Moves to                                  |
| ----------- | ----------------------------------------- |
| `h j k l`   | left, down, up, right                     |
| `w` / `b`   | next / previous word start                |
| `e`         | next word end                             |
| `0` / `$`   | start / end of line                       |
| `^`         | first non-blank character of line         |
| `gg` / `G`  | top / bottom of file                      |
| `{count}G`  | go to line number (for example `42G`)     |
| `f{char}`   | jump forward onto next `{char}` in line   |
| `t{char}`   | jump forward just before next `{char}`    |
| `;` / `,`   | repeat last `f`/`t` forward / backward    |
| `{` / `}`   | previous / next blank-line paragraph      |
| `%`         | jump to matching bracket `()[]{}`         |

Line numbers are hybrid (relative + absolute) in this config, so the number next
to a line is how far it is. To delete 5 lines down: `d5j`.

### Edit (verb + noun)

Verbs: `d` delete, `c` change (delete then insert), `y` yank (copy).
Combine any verb with any move above, or with a text object below.

| Command   | Effect                                          |
| --------- | ----------------------------------------------- |
| `dw`      | delete to next word                             |
| `d$` / `D`| delete to end of line                           |
| `dd`      | delete (cut) whole line                         |
| `cc`      | change whole line                               |
| `yy`      | yank whole line                                 |
| `ciw`     | change inner word (the killer move, learn this) |
| `diw`     | delete inner word                               |
| `ci"`     | change inside quotes                            |
| `ci(`     | change inside parentheses                       |
| `p` / `P` | paste after / before cursor                     |
| `x`       | delete character under cursor                   |
| `r{char}` | replace one character                           |
| `u`       | undo                                            |
| `Ctrl-r`  | redo                                            |
| `.`       | repeat the last change (hugely powerful)        |

### Text objects (the nouns for `c`/`d`/`y`/`v`)

`i` = inner (contents), `a` = around (contents plus delimiters).

| Object | Meaning              | Example use        |
| ------ | -------------------- | ------------------ |
| `iw`   | inner word           | `diw`, `ciw`       |
| `is`   | inner sentence       | `dis`              |
| `ip`   | inner paragraph      | `dip`, `vip`       |
| `i"`   | inside double quotes | `ci"`, `di"`       |
| `i(`   | inside parentheses   | `yi(`, `ci(`       |
| `i{`   | inside braces        | `ci{`              |
| `it`   | inside HTML/XML tag  | `cit`              |

### Search

| Key        | Does                                        |
| ---------- | ------------------------------------------- |
| `/text`    | search forward for `text`                   |
| `?text`    | search backward                             |
| `n` / `N`  | next / previous match                       |
| `*`        | search for word under cursor                |
| `Esc`      | clear the search highlight prompt           |

## Counts and repetition

Almost every command takes a count prefix: `{count}{command}`.

- `3w` move 3 words, `5j` down 5 lines, `2dd` delete 2 lines, `3p` paste 3 times.
- `.` repeats your last edit. `ciwNewText<Esc>` then `n` to the next match then `.`
  to change it too is a core editing loop.

## Coming from VS Code

| VS Code habit            | Vim way                                    |
| ------------------------ | ------------------------------------------ |
| Double-click a word      | `viw` (select) or `ciw` (replace it)       |
| Select a line            | `V`                                        |
| Ctrl-D multi-cursor edit | `ciwNew<Esc>` then `n` `.` `n` `.`         |
| Home / End               | `0` / `$`                                  |
| Ctrl-F find              | `/`                                        |
| Ctrl-Z undo              | `u`                                        |
| Cut / copy / paste line  | `dd` / `yy` / `p`                          |

## This setup's leader keys and helpers

Leader is `Space`, local leader is `,`. Press `Space` and wait: **which-key**
shows every available follow-up, so you can discover mappings without memorizing.

| Keys           | Does                                    |
| -------------- | --------------------------------------- |
| `Space` (wait) | which-key menu of all leader mappings   |
| `Space f f`    | find files                              |
| `Space f w`    | live grep (search text in project)      |
| `Space e`      | toggle file explorer (Neo-tree)         |
| `Space /`      | comment / uncomment                     |
| `gd`           | go to definition                        |
| `gr`           | find references                         |
| `K`            | hover documentation                     |
| `Space l a`    | code action                             |
| `Space l r`    | rename symbol                           |
| `[d` / `]d`    | previous / next diagnostic              |
| `Space a`      | Harpoon: pin current file               |
| `Space H`      | Harpoon: open the pinned-files menu     |
| `Space 1`-`4`  | Harpoon: jump to pinned file 1 to 4     |

## Git (lazygit)

The Neo-tree "Git" source is only a flat list of changed files. For a VS Code
style view that separates staged from unstaged, use lazygit.

| Keys        | Does                                         |
| ----------- | -------------------------------------------- |
| `Space g g` | open lazygit in a floating window            |
| `Space g`   | which-key menu of other git actions          |

Inside lazygit (the panels are Unstaged changes and Staged changes):

| Key       | Does                                            |
| --------- | ----------------------------------------------- |
| `Tab`     | move between panels (files, branches, commits)  |
| `j` / `k` | move down / up the file list                    |
| `Space`   | stage / unstage the selected file               |
| `Enter`   | open a file to stage / unstage individual hunks |
| `a`       | stage / unstage all                             |
| `c`       | commit (opens a message editor)                 |
| `P` / `p` | push / pull                                     |
| `d`       | view diff, `x` shows the keybinding help        |
| `q`       | quit back to Neovim                             |

Neo-tree auto-refreshes when you close lazygit, so its git symbols stay current.

## How to practice

1. Run `vimtutor` once, all the way through (about 30 minutes). Highest ROI.
2. Run `:VimBeGood` for 5 to 10 minutes a day to drill motions as a game.
3. Force movement without the mouse and arrow keys, but keep typing normally in
   insert mode. Add friction gradually.
4. When you catch yourself reaching for the mouse, pause and do it with a motion
   instead. That deliberate moment is where the muscle memory forms.

Give it about two weeks of daily contact. The core stops being conscious.
