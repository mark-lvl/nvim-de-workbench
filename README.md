# Neovim From Scratch: Data Architect Edition

A high-performance Neovim setup optimized for day-to-day data engineering:
- Agentic editing with AI assistance
- SQL-first workflows
- Async task execution for heavy operations
- Fast navigation, search, linting, and formatting
- Borderless Catppuccin Mocha UI tuned for Ghostty

## Purpose
This configuration is designed to make Neovim a practical control center for:
- Python, SQL, Rust, YAML, Markdown, shell workflows
- Database exploration and query work
- Project-wide search and symbol navigation
- Automated formatting + linting + language-server feedback
- Running long tasks (for example `dbt` commands) without blocking editing

## Core Design Goals
- Performance first: lazy loading, reduced background overhead, and fast defaults.
- Data-first ergonomics: Dadbod + SQL tooling + async job execution.
- Agentic workflow: 3-column intent (`Oil | Editor | Avante`).
- Visual consistency: Catppuccin Mocha, dim inactive windows, borderless floats.
- Safer defaults: local exrc/modelines disabled, pinned high-risk plugin commits.

## Major Enhancements Implemented
- Replaced theme baseline with `catppuccin/nvim` (Mocha).
- Added agentic sidebar integration via `Avante.nvim`.
- Added database workflow stack:
  - `vim-dadbod`
  - `vim-dadbod-ui`
  - `vim-dadbod-completion`
- Standardized async execution with `overseer.nvim` and `:DataRun`.
- Added diagnostics and navigation improvements:
  - `trouble.nvim`
  - `gitsigns.nvim`
  - `fzf-lua`
- Improved quality gates:
  - `conform.nvim` for formatting
  - `nvim-lint` for linting
  - LSP + Mason-managed tooling
- Removed redundancies/nonessential pieces:
  - removed `toggleterm.nvim` (replaced by Overseer)
  - removed `fidget.nvim`

## Security and Stability
- `vim.o.exrc = false`
- `vim.o.modeline = false`
- `avante.nvim` pinned to commit
- `nvim-treesitter` pinned to commit
- LSP detach cleanup for highlight autocmd safety

## Main Plugin Stack
- UI: `catppuccin`, `mini.statusline`, `dressing`
- Explorer/Search: `oil.nvim`, `fzf-lua`, `which-key`
- AI/Completion: `avante.nvim`, `blink.cmp`, `treesitter`
- LSP/Tooling: `nvim-lspconfig`, Mason plugins, `conform.nvim`, `nvim-lint`
- Data/Async: Dadbod plugins, `overseer.nvim`
- Diagnostics/Git: `trouble.nvim`, `gitsigns.nvim`

## What This Setup Is Best At
- Rapid project navigation and grep-driven coding
- SQL + database inspection from inside Neovim
- LSP-powered refactoring and symbol lookups
- Non-blocking data/CI commands via async tasks
- Tight feedback loops for formatting and linting

## Quick Start
1. Open Neovim in this config.
2. Run `:Lazy sync`.
3. Open `USAGE.md` for full operational walkthrough.
4. Open `KEYBINDINGS.md` for practical day-to-day shortcuts.
