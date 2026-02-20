# Keybindings Reference

Leader key is `<Space>`.

## Basic Navigation and Search

| Key | Mode | Action | Practical Use |
|---|---|---|---|
| `<leader>e` | Normal | Open Oil file explorer (float) | Jump between files/directories quickly |
| `<leader>ff` | Normal | Find files | Open files by fuzzy name |
| `<leader>fg` | Normal | Live grep project | Search codebase by text pattern |
| `<leader>/` | Normal | Grep current buffer | Search inside the current file |
| `<leader>fw` | Normal | Grep current word | Find symbol/text under cursor globally |
| `<leader>fo` | Normal | Old files | Reopen recent files |
| `<leader>fr` | Normal | Resume picker | Continue previous FZF session |
| `<leader><leader>` | Normal | Buffer list | Switch between active buffers fast |
| `<leader>fh` | Normal | Help tags | Jump into Neovim/plugin docs |
| `<leader>fk` | Normal | Keymaps picker | Discover existing mappings |
| `<leader>?` | Normal | Which-key (buffer local) | See local shortcut hints |
| `<Esc>` | Normal | Clear search highlight | Clean screen after search |

## Window Management and Movement

| Key | Mode | Action | Practical Use |
|---|---|---|---|
| `Ctrl+h` | Normal | Move to left split | Standard split navigation |
| `Ctrl+j` | Normal | Move to lower split | Standard split navigation |
| `Ctrl+k` | Normal | Move to upper split | Standard split navigation |
| `Ctrl+l` | Normal | Move to right split | Standard split navigation |
| `Alt+h` | Normal/Terminal | Move to left split | Ghostty-synced navigation |
| `Alt+j` | Normal/Terminal | Move to lower split | Ghostty-synced navigation |
| `Alt+k` | Normal/Terminal | Move to upper split | Ghostty-synced navigation |
| `Alt+l` | Normal/Terminal | Move to right split | Ghostty-synced navigation |
| `<Esc><Esc>` | Terminal | Exit to terminal-normal mode | Quickly leave terminal insert mode |

## AI, Database, and Async Data Tasks

| Key | Mode | Action | Practical Use |
|---|---|---|---|
| `<leader>a` | Normal | Toggle Avante sidebar and enforce 3-column layout intent | Agentic editing and refactoring |
| `<leader>db` | Normal | Toggle Dadbod UI | Open database dashboard |
| `<leader>dr` | Normal | Overseer run command prompt | Start long-running data jobs |
| `<leader>tt` | Normal | Toggle Overseer task list | Track async tasks/logs |

## Code Quality and Diagnostics

| Key | Mode | Action | Practical Use |
|---|---|---|---|
| `<leader>cf` | Normal | Format current file | Apply configured formatter pipeline |
| `<leader>cl` | Normal | Run lint for current buffer | Trigger ad-hoc lint run |
| `gl` | Normal | Open line diagnostics float | Inspect local errors/warnings quickly |
| `<leader>q` | Normal | Populate diagnostic location list | Batch inspect issues in location list |
| `<leader>xx` | Normal | Toggle Trouble diagnostics | Work through all diagnostics efficiently |
| `<leader>xq` | Normal | Toggle Trouble quickfix | Review quickfix results in panel |

## LSP Actions (Buffer-Local)

These mappings are active after an LSP attaches to the buffer.

| Key | Mode | Action | Practical Use |
|---|---|---|---|
| `grn` | Normal | Rename symbol | Safe project-wide refactors |
| `gra` | Normal/Visual | Code action | Apply suggested fixes/refactors |
| `grr` | Normal | References picker | Find all usages of symbol |
| `gri` | Normal | Implementations picker | Navigate interface/impl boundaries |
| `grd` | Normal | Definitions picker | Jump to symbol definition |
| `grD` | Normal | Declaration | Jump to declaration |
| `grt` | Normal | Type definition picker | Inspect types quickly |
| `gO` | Normal | Document symbols picker | Navigate symbols in current file |
| `gW` | Normal | Workspace symbols picker | Search symbols across workspace |
| `<leader>th` | Normal | Toggle inlay hints | Reduce/restore inline hint noise |

## Command Cheatsheet (No Key Required)

| Command | Purpose | Example |
|---|---|---|
| `:DataRun <cmd>` | Run async command through Overseer | `:DataRun dbt run` |
| `:OverseerRunCmd` | Prompt and run a task | `:OverseerRunCmd` |
| `:OverseerToggle` | Show/hide task list | `:OverseerToggle` |
| `:DBUI` / `:DBUIToggle` | Open/toggle database UI | `:DBUIToggle` |
| `:Mason` | Manage LSP/formatter/linter tools | `:Mason` |
| `:LspInfo` | Inspect active LSP servers | `:LspInfo` |
| `:Lazy` | Plugin manager UI | `:Lazy` |
| `:Lazy profile` | Startup profiling | `:Lazy profile` |
