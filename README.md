# dev-tools

Small command-line tools for running lots of parallel dev work (worktrees, coding agents) on one machine without melting it.

## Install

```sh
git clone https://github.com/themattmayfield/dev-tools.git
cd dev-tools && ./install.sh
```

This links each script in `bin/` into `~/.local/bin` (override with `BIN_DIR=...`). Edits in the repo take effect immediately.

## heavy

A "take a number" queue for CPU-heavy commands. Only a few run at once across the whole machine; the rest wait their turn.

```sh
heavy pnpm test          # waits for a free slot, then runs at low priority
heavy pnpm type-check
heavy status             # who holds each slot, and who's waiting
```

- **Slots:** 2 by default (`HEAVY_SLOTS=3` to change). A slot is held until the command and everything it started exits, and is released automatically if it crashes.
- **Priority:** commands run under `nice` 10 (`HEAVY_NICE`), so your editor and terminal stay responsive.
- **Quick commands skip the queue:** git, `node`/`tsx` scripts, Biome/ESLint/Prettier on named files, and `vitest run` with one or two file or name filters run immediately.
- **Nested calls** (a `heavy` command that itself calls `heavy`) run straight through instead of deadlocking.
- State lives in `~/.cache/heavy/`; it is safe to delete.

Requires Python 3 and a Unix system (macOS or Linux).

### Telling coding agents to use it

Add something like this to your `AGENTS.md` / `CLAUDE.md`:

> Use `heavy` for full test suites, type-checks, builds, and repo-wide lint. Run formatting of named files, one or two test files, small scripts, and git directly. Wrap only the expensive command, never a whole script. Never start watch mode.

## stack-sweep

Reports Docker Compose stacks that look abandoned. It never stops anything.

- **GONE:** the folder (worktree) that started the stack was deleted.
- **IDLE:** no file in that folder changed in the last 3 hours (`STACK_IDLE_HOURS`).

Writes `~/.cache/stack-sweep/last.txt` and sends a macOS notification when it finds something. Run it by hand or on a schedule (for example, hourly via cron or launchd).

macOS only (uses `osascript` for notifications).
