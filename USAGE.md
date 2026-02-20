# Usage Guide

This guide covers how to get productive quickly with the current Neovim setup.

## 1. First Run
1. Start Neovim in this config directory.
2. Run `:Lazy sync` to install/update plugins.
3. Run `:Mason` and confirm required tools are installed.
4. Restart Neovim once plugin/tool installation completes.

## 2. Core Workflow (Daily Loop)
1. Explore files with Oil (`<leader>e`).
2. Find targets with FZF (`<leader>ff`, `<leader>fg`, `<leader>/`).
3. Edit with LSP + Blink completion.
4. Format (`<leader>cf`) and lint (`<leader>cl`).
5. Run heavy jobs asynchronously (`<leader>dr` or `:DataRun ...`).
6. Review diagnostics in Trouble (`<leader>xx`) and fix iteratively.

## 3. Tool-by-Tool Walkthrough

## Oil.nvim (file explorer)
Purpose: fast file navigation with minimal UI friction.
- Open explorer float: `<leader>e`
- In agentic flow, `<leader>a` will ensure a left Oil sidebar for 3-column layout.
Practical usage:
1. Open Oil.
2. Navigate to target file/folder.
3. Return to edit buffer and continue with search/LSP.

## fzf-lua (search and discovery)
Purpose: fast search across files, symbols, help, diagnostics, and buffers.
Common operations:
- Files: `<leader>ff`
- Grep project: `<leader>fg`
- Grep current buffer: `<leader>/`
- Current word grep: `<leader>fw`
- Open buffers: `<leader><leader>`
- Diagnostics (doc): `<leader>fd`
- Keymaps/help discovery: `<leader>fk`, `<leader>fh`
Practical usage:
1. Use `<leader>fg` with a token from an error/log.
2. Jump to occurrences and apply fixes.
3. Use `<leader>fr` to resume previous picker state.

## LSP (nvim-lspconfig + Mason)
Purpose: language intelligence for Python, SQL, Lua, Rust, YAML, etc.
Default enabled servers include:
- `pyright`, `ruff`, `sqlls`, `rust_analyzer`, `yamlls`, `lua_ls`, `bashls`, `taplo`
LSP navigation (buffer-local once attached):
- Rename: `grn`
- Code action: `gra`
- References: `grr`
- Implementations: `gri`
- Definition: `grd`
- Declaration: `grD`
- Type definition: `grt`
- Document symbols: `gO`
- Workspace symbols: `gW`
- Toggle inlay hints: `<leader>th`
Practical usage:
1. Jump to symbol definition (`grd`).
2. Rename symbol safely (`grn`).
3. Apply quick fixes (`gra`).

## Blink.cmp (completion)
Purpose: low-latency completion with docs/signature support.
Behavior:
- LSP/path/snippet/buffer sources
- Borderless completion/docs/signature windows
Practical usage:
1. Trigger completion while typing.
2. Confirm completion and continue.
3. Use signature hints while editing function calls.

## Conform.nvim (formatting)
Purpose: consistent formatting by filetype.
Configured formatters include:
- Python: `isort` + `black`
- SQL: `sqlfluff`
- Rust: `rustfmt`
- Lua: `stylua`
- JS/TS/JSON/YAML/Markdown: Prettier variants
Actions:
- Format current file: `<leader>cf`
- Format-on-save is enabled.

## nvim-lint (linting)
Purpose: fast lint feedback on save/insert-leave.
Configured linters:
- Python: `ruff`
- SQL: `sqlfluff`
- YAML: `yamllint`
- Markdown: `markdownlint`
Actions:
- Manual lint run: `<leader>cl`
Practical usage:
1. Save file.
2. Open diagnostics float (`gl`) or Trouble (`<leader>xx`).
3. Fix and repeat.

## Trouble.nvim (diagnostics panel)
Purpose: structured diagnostics and quickfix list.
- Toggle diagnostics panel: `<leader>xx`
- Toggle quickfix panel: `<leader>xq`
Practical usage:
1. Run lint/LSP checks.
2. Open Trouble and process issues top-down.

## Gitsigns.nvim (git hunks)
Purpose: inline git signal while editing.
Current behavior:
- Signs in sign column
- Current line blame enabled
Practical usage:
1. Track local changes while editing ETL/SQL files.
2. Confirm which lines changed before staging/committing.

## Dadbod + Dadbod UI + Completion
Purpose: interactive SQL workflows from Neovim.
- Toggle DB UI: `<leader>db`
- SQL omni completion automatically enabled for SQL-like buffers.
Practical usage:
1. Open DB UI.
2. Select connection/schema/table.
3. Write SQL in a `.sql` buffer.
4. Use completion and diagnostics while iterating.

## Overseer.nvim (async task runner)
Purpose: non-blocking long-running commands.
- Run command interactively: `<leader>dr`
- Toggle task list: `<leader>tt`
- Direct command: `:DataRun <command>`
Examples:
- `:DataRun dbt run`
- `:DataRun dbt test`
- `:DataRun pytest -q`
- `:DataRun cargo test`
Practical usage:
1. Start a long-running task.
2. Keep editing while it runs.
3. Re-open task list to inspect logs and exit status.

## Avante.nvim (AI assistant)
Purpose: code assistance and agentic refactoring.
- Open/toggle agent sidebar: `<leader>a`
Notes:
- Loads on command (`AvanteAsk`, `AvanteToggle`).
- For first-time use, configure your model/provider credentials.

## 4. Window and Focus Management
- Normal mode split movement: `Ctrl+h/j/k/l`
- Ghostty-synced split movement: `Alt+h/j/k/l`
- Terminal escape: `<Esc><Esc>`

## 5. Diagnostics and Quality Flow
1. Save file.
2. Linter runs automatically.
3. If needed, open line diagnostics (`gl`).
4. Open Trouble (`<leader>xx`) for full issue list.
5. Apply LSP actions and re-run formatter/linter.

## 6. Safety Defaults
- Repo-local vimrc/modeline execution disabled.
- Key plugins pinned for reproducibility.
- Lazy update checker disabled for reduced background overhead.

## 7. Troubleshooting
- Plugin not available: run `:Lazy sync`.
- Missing formatter/linter binary: open `:Mason` and install tool.
- LSP missing for filetype: run `:LspInfo` and verify server install.
- Slow startup: run `:Lazy profile` and inspect heavy plugins.
