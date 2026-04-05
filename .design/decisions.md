# checklistd-cli — Design Decisions

## D001: Review failure signal
**Decision**: Non-zero exit code only.
A review command passes if it exits 0, regardless of whether it produces output.

## D002: Failure handling
**Decision**: Halt immediately on review failure.
Report the failure and stop. No retry, no skip. Keep it simple for v1.

## D003: Workflow definition format
**Decision**: File-based, with an abstraction layer.
Primary mode is file-based definitions (format TBD). The loader should be abstracted so other sources (inline, remote, etc) can be added later.

## D004: Tech stack
**Decision**: Go.
Single binary, strong CLI ecosystem, fast to build.

## D005: Input passing model
**Decision**: Stdin only.
checklistd is fundamentally an opinionated process pipeline orchestrator. At its core, it spawns processes via `execvp()` and pipes them together in a fixed, easy-to-reason-about way. Input flows via stdin between tasks. 

Shell-like conveniences (positional args `$1`, env vars, etc) are NOT built into the core execution model — they come via **built-in sugar commands** that wrap the raw `(file, argc, argv[])` calls. This keeps the core model dead simple and composable.

## D006: Workflow definition format
**Decision**: JSON files.

## D007: Execution model
**Decision**: Linear for v1, but DAG/branching should emerge naturally through composability and sugaring — not explicit branching syntax. Design the core model to not preclude this.

## D008: Output/display
**Decision**: Abstract display behind an interface. Support multiple renderers:
- Structured/machine-parseable output (for agent TUIs, non-interactive shells)
- Rich interactive output (for human TUI use)
- Streaming verbose (for debugging)

Key consideration: output must be both displayable AND parseable by agents (like Claude Code) that may invoke checklistd.
