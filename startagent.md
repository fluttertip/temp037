# Multi-Agent Flutter Dev Kit

Drop this into the root of any Flutter repo. It gives every AI coding
tool (Claude Code, GitHub Copilot, Cursor, Codex) a shared "external
brain" so you can freely switch tools mid-project without losing context.

## How it works
- `/docs/` holds the real content — project info, live state, decisions,
  tasks, and coding standards.
- `CLAUDE.md`, `.github/copilot-instructions.md`, `.cursor/rules/main.mdc`,
  and `AGENTS.md` are thin pointer files each tool reads automatically —
  they all just say "go read /docs first, and update STATE.md before you stop."

## First-time setup
1. Copy this whole folder into your Flutter project root.
2. Fill in `/docs/PROJECT.md` with your real stack/conventions.
3. Fill in `/docs/CODING_STANDARDS.md` if you want different rules than the defaults.
4. Add your first tasks to `/docs/TASKS.md`.

## Every session
Start every prompt with something like:
> "Read /docs/PROJECT.md, STATE.md, DECISIONS.md, and CODING_STANDARDS.md.
> Task: [describe it]. Update STATE.md before you stop."

(Claude Code / Copilot / Cursor / Codex will pick this up automatically
from their pointer file too — the reminder in your prompt is just belt-and-suspenders.)

## Switching agents mid-project
1. Tell the current agent: "Update STATE.md now with a full handoff —
   assume the next agent has zero memory of this conversation."
2. Skim STATE.md yourself, 30 seconds, to catch vagueness.
3. Open the new tool and say: "Read STATE.md and the other docs, then
   continue from where the previous agent left off."

That's the whole protocol. The discipline is just:
**never stop without writing state, never start without reading it.**
"# temp037" 
