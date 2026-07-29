# CODING_STANDARDS.md

> Flutter-specific rules every agent must follow. Keep the codebase
> consistent no matter which tool wrote which file.

## Before declaring any task "done"
- [ ] `flutter analyze` runs clean (no new warnings/errors)
- [ ] `flutter test` passes (or new tests added for new logic)
- [ ] No leftover debug prints / commented-out code
- [ ] STATE.md updated

## Widget Rules
- Prefer small, single-responsibility widgets over deeply nested build methods
- Extract widgets to their own files once a build method exceeds ~100 lines
- Use `const` constructors wherever possible
- No business logic inside widgets — goes in providers/blocs/use-cases

## State Management
- (match whatever you declared in PROJECT.md — be explicit)
- Don't introduce a second state management approach "just for this screen"

## Error Handling
- Use a consistent Result/Either-style wrapper or try/catch + typed exceptions
  (declare which one in PROJECT.md, follow it everywhere)
- User-facing errors go through a single shared error-display mechanism, not
  ad-hoc SnackBars scattered everywhere

## Theming
- All colors/text styles come from the app theme — no hardcoded hex colors
  in widgets

## Testing
- Unit tests for business logic (use cases, providers, blocs)
- Widget tests for critical flows
- Don't skip tests to "save time" — flag it in STATE.md instead if skipped

## Git Hygiene
- Small, scoped commits with clear messages
- Don't commit generated files (check .gitignore)
