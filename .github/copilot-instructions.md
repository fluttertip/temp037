# Copilot Instructions

Before doing anything, read (in this order):
1. /docs/PROJECT.md
2. /docs/STATE.md
3. /docs/DECISIONS.md
4. /docs/CODING_STANDARDS.md
5. /docs/TASKS.md

Follow the conventions and past decisions in those files. Do not
reverse a logged decision without flagging it explicitly to the user.

Before ending this session (context running low, or task complete):
- Update /docs/STATE.md with a full handoff: what's done, what's in
  progress, exact file/line context, next concrete step.
- Log any significant new decision in /docs/DECISIONS.md.
- Run `flutter analyze` and note the result in STATE.md.
- Move completed items from TASKS.md "In Progress" to "Done".

Assume the next session may be a different AI tool with zero memory
of this conversation — the docs are the only handoff mechanism.
