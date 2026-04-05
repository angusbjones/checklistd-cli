# checklistd-cli — Concept

## Problem Statement
When orchestrating multi-step workflows (especially those involving AI agents), the caller lacks confidence that each step executed correctly. Skills/scripts are non-deterministic and become harder to trust as pipelines grow in complexity.

## Core Idea
A CLI tool that runs a defined sequence of "tasks", where each task has:
- **Action**: A shell command that performs work
- **Review**: An independent shell command that verifies the action did what was expected

The separation between action and review — and the deliberate isolation of review from action output — creates a trust boundary. The review command can only confirm success by inspecting external state, not by being fed the action's self-reported output.

## Data Flow Model
- Task 1's action receives user-provided input
- Task 1's review receives the **same** input as its action (not action output)
- Task 2's action receives Task 1's **review output** as input
- Task 2's review receives the **same** input as Task 2's action (i.e., Task 1's review output)
- ...and so on

This means the review command is the "gate" — its output is what the next task sees, and it only produces output if verification passes.

## Example Workflows

### Shell-based
```json
[
  {"name": "makedir", "action": "mkdir $1", "review": "test -d $1 && echo \"$1\""},
  {"name": "fill-directory", "action": "./some-action-script.sh $1", "review": "./some-review-script.sh $1"}
]
```

### Agent-based
```json
[
  {"name": "some-claude-task", "action": "claude -p \"/some-skill $1\"", "review": "./some-review-script.sh $1"}
]
```
