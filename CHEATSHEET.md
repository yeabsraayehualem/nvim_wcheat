# Neovim cheat sheet

This setup uses **Space** as `<leader>`. Keys are grouped by what they do: `<leader>f` find, `<leader>g` Git, `<leader>h` Git hunks, `<leader>l` language tools, `<leader>t` terminals. Press **Space** and pause to see what comes next.

## Start here

### Getting help

| Keys | Action |
|---|---|
| Press `Space` and wait | Pop-up guide to every leader key |
| `<leader>pk` | Search all key mappings |
| `<leader>?` | Open this cheat sheet in the browser |
| `<leader>fH` | Search Neovim's built-in help |

### A typical session

1. Open a project: `nvim .` (the file explorer opens with its search box ready).
2. Find a file: type in the explorer, or `Ctrl-p`; search code with `<leader>fg`.
3. Jump to a symbol with `gd`; see its callers with `gr`.
4. Fix or format: `<leader>ca`, then `<leader>fm`.
5. Review and commit: `<leader>gs`, stage with `-`, then `<leader>gc`.

## Coming from VS Code

| VS Code | Here |
|---|---|
| `Ctrl+P` quick open | `Ctrl-p` or `<leader>ff` |
| `Ctrl+Shift+P` command palette | `<leader>pk` (keymaps) or `:` |
| `Ctrl+B` sidebar | `Ctrl-n` |
| `Ctrl+Shift+F` search project | `<leader>fg` |
| `Ctrl+Shift+H` replace in project | `<leader>fg`, then `Ctrl-q`, then `:cdo s/old/new/gc \| update` |
| `Ctrl+S` save | `Ctrl-s` or `<leader>w` |
| `Ctrl+Tab` next open file | `]b` / `[b`, or `<leader>fb` to pick one |
| `Ctrl+W` close tab | `<leader>bd` |
| `` Ctrl+` `` terminal | `Ctrl-\` |
| `Ctrl+/` comment | `gcc` for a line, `gc` on a selection or motion |
| `Ctrl+D` next occurrence | `*`, then `cgn`, type, `Esc`, then `.` for each next match |
| `F12` go to definition | `gd` |
| `Shift+F12` references | `gr` |
| `Alt+Left` go back | `Ctrl-o` |
| `F2` rename symbol | `<leader>rn` |
| `Ctrl+.` quick fix | `<leader>ca` |
| `Ctrl+Shift+O` symbols in file | `<leader>fs` |
| `Ctrl+T` symbols in workspace | `<leader>fS` |
| `Ctrl+Shift+M` problems | `<leader>xx` |
| `Shift+Alt+F` format | `<leader>fm` |
| `Ctrl+Shift+G` source control | `<leader>gs` |
| Tab through snippet fields | `Ctrl-l` / `Ctrl-h` |

## Moving around

### Motions

| Keys | Motion |
|---|---|
| `h` `j` `k` `l` | Left, down, up, right |
| `w` / `b` | Next / previous word start |
| `e` / `ge` | Next / previous word end |
| `W` / `B` / `E` | Same, treating punctuation as part of the word |
| `0` / `^` / `$` | Line start / first non-blank / line end |
| `g_` | Last non-blank character on the line |
| `gg` / `G` | First / last line of the file |
| `42G` or `:42` | Go to line 42 |
| `{` / `}` | Previous / next paragraph |
| `(` / `)` | Previous / next sentence |
| `%` | Jump between matching `()`, `[]`, or `{}` |
| `f{char}` / `F{char}` | Find a character forward / backward on this line |
| `t{char}` / `T{char}` | Stop just before / after a character on this line |
| `;` / `,` | Repeat the last `f`/`t` / repeat it in reverse |

Put a count before a motion to repeat it: `5j` moves down five lines, `3w` moves three words.

### Scrolling and the screen

| Keys | Action |
|---|---|
| `Ctrl-d` / `Ctrl-u` | Scroll down / up 10 lines, cursor centered |
| `Ctrl-f` / `Ctrl-b` | Full page down / up |
| `H` / `M` / `L` | Top / middle / bottom of the visible screen |
| `zz` / `zt` / `zb` | Put the current line in the middle / at the top / at the bottom |

### Jumps and marks

| Keys | Action |
|---|---|
| `Ctrl-o` / `Ctrl-i` | Back / forward through places you jumped from |
| `g;` / `g,` | Back / forward through places you changed |
| `ma` | Set mark `a` at the cursor |
| `` `a `` / `'a` | Jump to mark `a` exactly / to its line |
| `` `` `` / `''` | Return to where you were before the last jump |
| `gv` | Reselect the last Visual selection |

Marks `a`–`z` belong to one file; `A`–`Z` jump across files. Set one before diving into a large Odoo model so you can get back.

## Editing

### The operator formula

Most edits are **operator + [count] + motion**. The operator says what to do; the motion says how far.

| Operator | Action |
|---|---|
| `d` | Delete |
| `c` | Change (delete, then type) |
| `y` | Yank (copy) |
| `>` / `<` | Indent / unindent |
| `gU` / `gu` | Uppercase / lowercase |

Examples: `dw` deletes to the next word, `c}` changes to the end of the paragraph, `d3j` deletes this line and the next three. Double an operator for the whole line: `dd`, `cc`, `yy`, `>>`.

### Text objects

Use after an operator or in Visual mode. `i` means **inside**; `a` means **around**, including the brackets, quotes, or space.

| Text object | Examples |
|---|---|
| Word | `ciw` change word; `daw` delete word and its space |
| WORD | `ciW` change a whole whitespace-separated token |
| Quotes | `ci"`, `ci'`, `da"` |
| Parentheses | `ci(` inside; `da(` around |
| Brackets / braces | `di[` / `da{` |
| HTML / XML tag | `cit` inside a tag; `dat` the whole tag |
| Paragraph | `yap` copy paragraph; `dap` delete paragraph |
| Git hunk | `vih` select the changed block |

`ci(` replaces function arguments and `ci{` replaces a block's body. Text objects understand nesting, so they are safer than counting brackets.

### Inserting and changing

| Keys | Action |
|---|---|
| `i` / `a` | Insert before / after the cursor |
| `I` / `A` | Insert at the start / end of the line |
| `o` / `O` | Open a new line below / above |
| `Esc` or `Ctrl-c` | Back to Normal mode |
| `C` / `D` | Change / delete to the end of the line |
| `s` / `S` | Change one character / the whole line |
| `x` / `X` | Delete the character under / before the cursor |
| `r{char}` | Replace one character |
| `J` | Join the next line onto this one |
| `Ctrl-a` / `Ctrl-x` | Increment / decrement the number under the cursor |
| `gcc` / `gc` + motion | Toggle comment on a line / over a motion or selection |

### Visual mode

| Keys | Action |
|---|---|
| `v` / `V` / `Ctrl-v` | Select characters / lines / a block |
| `o` | Jump to the other end of the selection |
| `>` / `<` | Indent / unindent and keep the selection |
| `J` / `K` | Move the selected lines down / up |
| `p` | Replace the selection without losing what you copied |

### Copy, paste, undo, and repeat

| Keys | Action |
|---|---|
| `yy` / `dd` / `p` / `P` | Copy line / cut line / paste after / paste before |
| `<leader>d` | Delete without overwriting what you copied |
| `"ay` / `"ap` | Copy into / paste from register `a` |
| `u` / `Ctrl-r` | Undo / redo |
| `.` | Repeat the last change |
| `qa` … `q`, then `@a` | Record a macro into `a`, then replay it |
| `@:` | Repeat the last `:` command |

Copying already uses the system clipboard, so `y` and `p` work with other apps.

## Search and replace

### In this file

| Keys | Action |
|---|---|
| `/text` / `?text` | Search forward / backward; press `Enter` |
| `n` / `N` | Next / previous match, centered |
| `*` / `#` | Search the word under the cursor forward / backward |
| `gn` | Select the next match, e.g. `cgn` to change it, then `.` for each next |
| `<leader>s` | Replace the word under the cursor everywhere in the file |
| `:%s/old/new/gc` | Replace with a confirm prompt for each match |
| `Ctrl-c` | Clear the search highlight |

### Across the project

| Keys | Action |
|---|---|
| `<leader>fg` | Search text in every file |
| `<leader>fp` / `fj` / `fx` / `fh` / `fd` | Search text in Python / JS+TS / XML / HTML / Dart files only |
| `<leader>ps` | Search the project for the word under the cursor |
| `Ctrl-q` in the results | Send every match to the quickfix list |
| `:cdo s/old/new/gc \| update` | Replace in every quickfix match and save |

## Files and windows

### File explorer

The explorer keeps a search box at the top. It opens with `nvim .`, or with `Ctrl-n`.

| Keys | Action |
|---|---|
| `Ctrl-n` | Open or close the explorer (works from inside it too) |
| `<leader>e` | Jump to the explorer's search box |
| Type in the search box | Filter the tree by file name |
| `Down` / `Up`, then `Enter` | Pick a match; `Enter` opens a file or reveals a folder |
| `Esc` in the search box | Move into the tree; `/` goes back to the search box |
| `l` or `Enter` / `h` | Open a file or folder / close a folder |
| `Backspace` | Go up to the parent folder |
| `a` | Add a file (end the name with `/` for a folder) |
| `r` / `d` | Rename / delete to trash |
| `c` / `m` | Copy / move |
| `y` then `p` | Copy files and paste them elsewhere |
| `H` / `I` | Show or hide hidden / Git-ignored files |
| `]g` / `[g` | Next / previous changed file |

### Find files

| Keys | Action |
|---|---|
| `Ctrl-p` or `<leader>ff` | Find a file by name, with preview |
| `<leader>fa` | Find files, including hidden ones |
| `<leader>fo` | Recent files |
| `<leader>fe` | Browse folders in a pop-up with search (`<leader>fE` starts at the current file) |
| `-` / `<leader>-` | Edit folders like text (Mini Files) at the current / file's folder |
| `<leader>pf` | Find files (Mini Pick alternative) |

In the `<leader>fe` browser: `Enter` opens or enters, `Ctrl-g` goes up, `Alt-c` / `Alt-r` / `Alt-d` create / rename / delete, `Ctrl-h` shows hidden files.

### Open files and tabs

| Keys | Action |
|---|---|
| `]b` / `[b` | Next / previous open file in the tab bar |
| `<leader>fb` | Pick from open files |
| `<leader>ob` | Open files in a sidebar (`Enter` switches, `d` closes) |
| `<leader>w` or `Ctrl-s` | Save |
| `<leader>bd` | Close the current file |
| `<leader>q` | Quit, asking about unsaved changes |
| `gt` / `gT` | Next / previous tab page (for example, the Git panel) |

### Splits

| Keys | Action |
|---|---|
| `:vsplit` / `:split` | Split the window side by side / top and bottom |
| `Ctrl-h` / `Ctrl-j` / `Ctrl-k` / `Ctrl-l` | Move to the split on the left / below / above / right |
| `Ctrl-w q` | Close the current split |

## Code intelligence

### Navigation

| Keys | Action |
|---|---|
| `gd` / `gD` | Go to definition / declaration |
| `gi` | Go to implementation |
| `gr` | List references |
| `K` | Show documentation |
| `<leader>fs` / `<leader>fS` | Symbols in this file / the whole project |
| `<leader>fr` | Search references |

### Fixes and refactors

| Keys | Action |
|---|---|
| `<leader>ca` | Code action: add imports, quick fixes, refactors |
| `<leader>rn` | Rename a symbol everywhere |
| `<leader>fm` | Format the file |
| `<leader>li` | Toggle inline type hints |

Format on save is off on purpose, so a save never rewrites a whole legacy Odoo file.

### Diagnostics

| Keys | Action |
|---|---|
| `]d` / `[d` | Next / previous problem |
| `<leader>ld` | Show the problem at the cursor |
| `<leader>xx` | List all problems |

### Completion and snippets

| Keys | Action |
|---|---|
| Type | Suggestions appear on their own |
| `Ctrl-Space` | Ask for suggestions now |
| `Tab` | Accept the highlighted or first suggestion |
| `Enter` | Accept the highlighted suggestion; otherwise a new line |
| `Up` / `Down` or `Ctrl-n` / `Ctrl-p` | Move through suggestions |
| `Ctrl-e` | Close the menu |
| `Ctrl-l` / `Ctrl-h` | Next / previous field in a snippet |

## Odoo snippets

In an `.xml`, `.py`, or `ir.model.access.csv` file, type a name and press `Tab`, then fill in the fields with `Ctrl-l` / `Ctrl-h`. Fields with the same value update together. Type `o` or part of a name to browse; a complete name such as `omenu` shows only that snippet. They target Odoo 17 and 18; on 16 or older, use `<tree>` and `attrs`, and replace `<chatter/>`.

### Views

| Type | Inserts |
|---|---|
| `oform` / `oformc` | Form view / form with header, title, and chatter |
| `olist` | List view |
| `osearch` | Search view with a filter and group by |
| `okanban` / `ocalendar` | Kanban / calendar view |
| `opivot` / `ograph` | Pivot / graph view |
| `oinherit` | Inherited view with xpath |
| `oxpath` / `oattr` | Xpath / xpath changing attributes |

### Fields and form parts

| Type | Inserts |
|---|---|
| `ofield` | `<field name=""/>` |
| `ofieldv` / `ofieldr` | Field with a value / with `ref` |
| `ofieldw` / `ofieldi` | Field with a widget / with `invisible` |
| `oheader` / `ochatter` | Form header with statusbar / chatter |
| `onotebook` / `opage` | Notebook with a page / single page |
| `ogroup` | Two-column group |
| `obutton` / `obuttona` | Object button / action button |
| `osmart` | Smart button box |

### Wizards

| Type | In | Inserts |
|---|---|---|
| `owizard` | Python | Wizard model (`TransientModel`) with a confirm method |
| `owizopen` | Python | Button method that opens a wizard, passing the current record |
| `owizform` | XML | Wizard form with Confirm / Cancel buttons in the footer |
| `owizaction` | XML | Action that opens a model in a dialog |
| `oaccess` | CSV | Access rule line; every wizard model needs one |

### Button method returns (Python)

| Type | Returns |
|---|---|
| `oretwizard` | Open a wizard in a dialog |
| `oretform` | Open a record's form |
| `oretlist` | Open a filtered list of records |
| `oretxml` | An existing XML action, with a domain |
| `oretclose` | Close the wizard |
| `oretnotify` | Show a notification, then close the wizard |
| `oretreload` | Reload the page |
| `oreturl` | Open a URL |

### Actions, menus, and data

| Type | Inserts |
|---|---|
| `oaction` | Window action |
| `omenuroot` / `omenug` / `omenu` | Root menu / menu group / menu item with an action |
| `oodoo` / `odata` | XML file skeleton / `noupdate` data block |
| `orecord` | Generic record |
| `osequence` | `ir.sequence` record |
| `ocron` | Scheduled action |
| `ogroupsec` / `orule` | Security group / record rule |
| `oreport` / `oreportt` | PDF report action / QWeb report template |
| `otemplate` | QWeb template |

Add your own in `snippets/xml.json`, `snippets/python.json`, or `snippets/csv.json`.

## Git

### Source control panel

`<leader>gs` opens VS Code's Source Control equivalent in its own tab: changed files on the left, the diff on the right.

| Keys | Action |
|---|---|
| `<leader>gs` / `<leader>gq` | Open / close the panel |
| `gt` / `gT` | Switch to your files / back to the panel, leaving it open |
| `gf` | Open the selected file in your editing tab |
| `Tab` / `Shift-Tab` | Next / previous changed file |
| `-` | Stage or unstage the file (the `+` in VS Code) |
| `S` / `U` | Stage all / unstage all |
| `X` | Discard the file's changes |

The right side of the diff is your real file: edit it and save with `Ctrl-s`. The left side is the old version.

### Committing

| Keys | Action |
|---|---|
| `<leader>gc` | Write the commit message for staged changes |
| `i`, type, `Esc`, `:wq` | Write the message and commit; `:q!` cancels |
| `<leader>gp` / `<leader>gP` | Push / pull |

**A normal commit:** `<leader>gs`, review with `Tab`, stage with `-`, `<leader>gc`, type the message, `:wq`, then `<leader>gp`.

### While you are editing

| Keys | Action |
|---|---|
| `]h` / `[h` | Next / previous changed block (hunk) |
| `<leader>hp` | Preview the hunk |
| `<leader>hs` | Stage or unstage the hunk; in Visual mode, only the selected lines |
| `<leader>hr` | Discard the hunk; in Visual mode, only the selected lines |
| `<leader>hS` / `<leader>hR` | Stage / discard the whole file |
| `<leader>gd` | Compare the file with what's staged, side by side |
| `<leader>og` | Changed files in a sidebar |

### History and blame

| Keys | Action |
|---|---|
| `<leader>gb` | Who changed this line, with the full commit |
| `<leader>gt` | Toggle inline blame on the current line |
| `<leader>gB` | Blame for the whole file |
| `<leader>gh` | This file's history with diffs |
| `<leader>gH` | Repository history |

### Merge conflicts

Open `<leader>gs` during a merge or rebase; conflicted files are listed first.

| Keys | Action |
|---|---|
| `]x` / `[x` | Next / previous conflict |
| `<leader>co` / `<leader>ct` | Accept ours (current) / theirs (incoming) |
| `<leader>cb` / `<leader>ca` | Accept base / accept all versions |
| `dx` | Delete the conflict region |
| `-` | Stage the resolved file |

### Other Git tools

| Keys | Action |
|---|---|
| `<leader>gl` | Lazygit for branches, stashes, and rebases; `q` closes, `?` lists keys |
| `<leader>gg` | Fugitive status: `s` stage, `u` unstage, `=` inline diff, `cc` commit, `ca` amend |
| `:Git <anything>` | Any Git command, e.g. `:Git switch -c feature/x`, `:Git stash` |

## Terminal

| Keys | Action |
|---|---|
| `Ctrl-\` | Toggle the terminal at the bottom |
| `<leader>tf` / `<leader>tv` | Floating / side terminal |
| `<leader>tn` or `Alt-\` | New terminal, split beside the open one (`Alt-\` works inside a terminal too) |
| `2 Ctrl-\`, `3 Ctrl-\`, … | Toggle terminal 2, 3, … |
| `<leader>ts` | Pick a terminal from a list |
| `<leader>ta` | Show or hide all terminals |
| `<leader>tr` | Name the current terminal, e.g. `server` |
| `exit` or `Ctrl-d` | Close a terminal for good |
| `Esc Esc` | Leave typing mode in the terminal, to scroll or copy |
| `Ctrl-h` / `Ctrl-j` / `Ctrl-k` / `Ctrl-l` | Move from the terminal to another split |

Run dev servers here: `python manage.py runserver`, `uv run fastapi dev`, `pnpm dev`, `go run .`, `cargo run`.

## Your stacks

All of these work when you run `nvim .` from the project root.

| Stack | Language tools | Good to know |
|---|---|---|
| Odoo | basedpyright, ruff, lemminx (XML) | Addons are detected by `__manifest__.py`, and false errors from dynamic model fields are silenced. Set `ODOO_SRC` to an Odoo checkout to get `gd` into core. |
| Django | basedpyright, ruff, html, emmet | Templates using `{% %}` open as `htmldjango`, with HTML tools, tag closing, and `djlint` formatting. |
| FastAPI | basedpyright, ruff | A `.venv`, `venv`, or `env` in the project root is used automatically, so imports resolve. |
| React / Next.js | ts_ls, eslint, tailwindcss, emmet | Tags auto-close and rename together. `<leader>fm` uses the project's Prettier when it has one. |
| Go | gopls | `<leader>fm` runs `goimports`, then `gofmt`. |
| Rust | rust-analyzer (from rustup) | Problems come from `clippy`. `<leader>li` toggles inline type hints. |
| Docker / TOML | dockerls, taplo | Hover and validation in Dockerfiles, `Cargo.toml`, and `pyproject.toml`. |

An in-editor debugger is not set up.

## Look and feel

| What | How |
|---|---|
| Theme | Catppuccin Mocha; try `:colorscheme catppuccin-latte` or `moonfly` for a session |
| Change the theme for good | Edit `flavour = "mocha"` in `init.lua` |
| Ghostty background image | `~/.config/ghostty/config`: `background-image-opacity` (lower is subtler) |
| Reload Ghostty's config | `Ctrl+Shift+,` |
| Ptyxis transparency | `gsettings set org.gnome.Ptyxis.Profile:/org/gnome/Ptyxis/Profiles/4f344bfcd4b1dd3a1007e5a16a19af23/ opacity 0.85` |

## Maintenance

| Keys / command | Action |
|---|---|
| `<leader>re` or `:restart` | Restart Neovim after config changes |
| `:PackUpdate` | Update all plugins (`:PackUpdate name` for one) |
| `:Mason` | Install or update language servers and tools |
| `:lsp restart` | Restart language servers, e.g. after installing dependencies |
| `:checkhealth vim.lsp` | See which language servers are attached |
| `:checkhealth` | Diagnose the whole setup |

This config needs a Neovim 0.13 nightly and a C compiler. Mason installs language servers, formatters, and the Tree-sitter CLI on startup; syntax parsers install on the launch after that.
