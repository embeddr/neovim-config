# Ethan's Neovim Configuration

## Requirements

- Neovim 0.12 or newer and Git.
- `zsh`, `bash`, or `sh` for shell commands and Floaterm.
- `curl`, `tar`, a C compiler, and `tree-sitter` 0.26.1 or newer from the `tree-sitter-cli` package. [Tree-sitter requirements](https://github.com/nvim-treesitter/nvim-treesitter/blob/main/README.md#requirements)
- `unzip`, GNU `tar` (`tar` or `gtar`), and `gzip` for Mason. [Mason requirements](https://github.com/mason-org/mason.nvim#requirements)
- Node.js and `npm` for Pyright.
- Ripgrep (`rg`) for Telescope live grep and `:Rg`.

### Optional tools

- `fd` for Telescope file discovery and browsing.
- `xxd` for hex editing with `:HexToggle`.
- Nerd Font 3.3 or newer for terminal icons. JetBrainsMonoNL Nerd Font is my preferred font.
- `codex` or `claude` for the corresponding Floaterm terminal.
- A clipboard provider for system copy and paste. macOS uses `pbcopy` and `pbpaste`, SSH uses OSC 52, and local Linux can use `wl-clipboard` or `xclip`. [Clipboard providers](https://neovim.io/doc/user/provider/#clipboard)

## Setup

Put this checkout at `~/.config/nvim` and start Neovim. `vim.pack` installs the plugins using [nvim-pack-lock.json](nvim-pack-lock.json).

Startup also requests the configured Tree-sitter parsers and installs clangd, rust-analyzer, Pyright, and Lua Language Server through Mason. Use `:Mason` to check installations and `:checkhealth` to diagnose missing tools.

## Hotkeys

`<Leader>` is the default backslash key (`\`). `<Space>` is written separately for mappings that use Space directly. These tables cover the config's custom mappings, the enabled completion preset, and Floaterm's sidebar shortcuts.

### Editing, buffers, and windows

| Key | Mode | Action |
| --- | --- | --- |
| `<C-j>` | Normal | Smooth-scroll down half a page |
| `<C-k>` | Normal | Smooth-scroll up half a page |
| `gg`, `G` | Normal, Visual, Select | Jump to the first or last line with vim-smoothie's experimental scrolling enabled. A count selects a line. |
| `q` | Normal, Visual, Select, Operator-pending | Disabled globally to prevent accidental macro recording. Some plugin buffers give it a local action. |
| `<Leader>w` | Normal | Toggle line wrapping in the current window |
| `-`, `=` | Normal | Previous or next buffer |
| `<Leader>1` through `<Leader>9` | Normal | Jump to a buffer by its ordinal position in the bufferline |
| `<Leader>d` | Normal | Force-delete the current buffer, potentially discarding unsaved edits |
| `<Leader>h` | Normal | Delete hidden buffers without forcing |
| `<Leader>hh` | Normal | Force-delete hidden buffers, potentially discarding unsaved edits |
| `<Leader>c` | Normal | Close the current window, or run `:confirm qall` when the current tab has one non-floating window |
| `<S-Tab>` | Insert | Unindent the current line |

### Completion

| Key | Mode | Action |
| --- | --- | --- |
| `<C-Space>` | Insert | Open completion manually |
| `<C-j>`, `<C-k>` | Insert | Select the next or previous item. The global fallback also supports the native popup menu. |
| `<Down>`, `<Up>` | Insert | Select the next or previous item through the nvim-cmp preset |
| `<C-n>`, `<C-p>` | Insert | Move to the next or previous item and insert it, or trigger completion when the menu is closed |
| `<C-b>`, `<C-f>` | Insert | Scroll completion documentation up or down |
| `<C-q>`, `<C-e>` | Insert | Abort completion |
| `<CR>` | Insert | Confirm completion. If the menu is open with no item selected, accept the first item. |
| `<C-y>` | Insert | Confirm an explicitly selected completion item |

### LSP and diagnostics

All keys here are Normal mode. The LSP actions are buffer-local after a server attaches. Diagnostic navigation is global.

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gtd` | Go to type definition |
| `gr` | Find references |
| `gh` | Show hover information |
| `gs` | Show signature help |
| `gi` | Go to implementation |
| `<Space>rn` | Rename the symbol |
| `<Space>ca` | Show code actions |
| `[d`, `]d` | Jump to the previous or next diagnostic with the popup disabled |

### Telescope

| Key | Mode or context | Action |
| --- | --- | --- |
| `<Leader>f` | Normal | Find Git-tracked files |
| `<Leader>F` | Normal | Find files in the working directory |
| `<Leader>l` | Normal | Search file contents with live grep |
| `<Leader>r` | Normal | Find LSP references in Telescope |
| `<Leader>s` | Normal | List document symbols without variables |
| `<Leader>S` | Normal | List all document symbols |
| `<Leader>v` | Normal | Browse the current file's directory and select the current file |
| `<Leader>V` | Normal | Browse the working directory |
| `<C-j>`, `<C-k>` | Picker Insert mode | Move to the next or previous result |
| `<C-q>` | Picker Insert mode | Send selected results, or all results if there is no selection, to quickfix and open it |
| `h`, `l` | File browser, Normal | Go to the parent directory or open the highlighted entry |
| `q` | File browser, Normal | Close the picker |
| `v` | File browser, Normal | Toggle hidden files |
| `s` | File browser, Normal | Toggle selection of the highlighted entry |
| `c`, `x` | File browser, Normal | Copy or move entries |
| `d`, `n` | File browser, Normal | Delete selected entries or create a file or directory |

### Git

| Key | Mode | Action |
| --- | --- | --- |
| `<Leader>b` | Normal, Visual | Open the current file or selected lines on GitHub or GitLab |
| `[h`, `]h` | Normal | Jump to the previous or next hunk. In diff windows these use the native `[c` and `]c` motions. |
| `<Leader>gs` | Normal, Visual | Stage the current hunk or selected lines |
| `<Leader>gr` | Normal, Visual | Reset the current hunk or selected lines |
| `<Leader>gd` | Normal | Preview the current hunk |
| `<Leader>ga` | Normal | Stage the current file |
