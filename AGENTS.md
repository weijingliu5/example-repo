# AGENTS.md - Operational Rules for Agents

## The Non-Negotiable "Gate"
Every task MUST pass the Gate before it is considered complete. No exceptions.
The Gate command for this repository is:
`pnpm gate` (which executes: `pnpm lint && pnpm build && pnpm test`)

## Atomic Agentic Committing
- One logical change per commit.
- Agents should commit early and often once the Gate passes.
- Use descriptive commit messages following Conventional Commits.

## Closing the Loop
1. **Identify**: Read the task/issue.
2. **Execute**: Modify the code.
3. **Verify (The Gate)**: Run the Gate. If it fails, fix and repeat until it passes.
4. **Commit/Push**: Only after the Gate is green.

## Workspace Structure
- `memory/`: Daily logs (`YYYY-MM-DD.md`).
- `MEMORY.md`: Long-term curated memory.
- `ACTIVE_TASKS.md`: Orchestration of current work.
- `scripts/gatekeeper.sh`: The local validation script.
