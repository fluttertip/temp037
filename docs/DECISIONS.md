# DECISIONS.md

> Mini architecture-decision log. One entry per meaningful decision.
> Purpose: stop future agents from silently reversing past decisions.
> Newest entries at the top.

---

### 2026-07-29 — Full project upgrade to Clean Architecture + modern UI
- **Decision:** Complete restructure to feature-first clean architecture with core/ layer.
- **Why:** The original codebase had flat structure, mixed concerns (business logic in UI), dead code, no error handling pattern, and basic UI. Recruiters need to see product-quality code with state management, clean architecture, and polished UX.
- **Alternatives considered:** Incremental refactor (would leave half-baked structure), full rewrite (too risky for working app).
- **Agent/session:** Cline, upgrade session.

### 2026-07-29 — Use go_router for navigation
- **Decision:** Replace static routes map with go_router for declarative, type-safe routing.
- **Why:** go_router supports deep linking, redirect guards (auth state), and is the Flutter recommended router. The old Map-based routing is inflexible and doesn't support auth guards properly.
- **Alternatives considered:** Keeping old routes map (too basic), auto_route (too much codegen).
- **Agent/session:** Cline, upgrade session.

### 2026-07-29 — Result pattern for error handling
- **Decision:** Use a simple Result<T> sealed class for all business logic operations.
- **Why:** Old code used try/catch with print statements and scattered SnackBars. Result pattern gives type-safe success/failure handling and consistent error propagation.
- **Alternatives considered:** Freezed union types (too much codegen for this size), dartz Either (heavy dependency).
- **Agent/session:** Cline, upgrade session.

### 2026-07-29 — Keep Provider, not migrating to Riverpod/Bloc
- **Decision:** Retain Provider as state management but use it correctly with clean architecture separation.
- **Why:** The app already uses Provider extensively. Migrating to Riverpod/Bloc would be a massive rewrite with no incremental benefit for a portfolio project. Provider with proper service/repository pattern demonstrates clean architecture understanding equally well.
- **Alternatives considered:** Riverpod (better but massive refactor), Bloc (too verbose for this app size).
- **Agent/session:** Cline, upgrade session.

---

### Example
### 2026-07-29 — Use Riverpod instead of Bloc
- **Decision:** State management is Riverpod (riverpod + hooks_riverpod) project-wide.
- **Why:** Less boilerplate for this team size, better testability with overrides.
- **Alternatives considered:** Bloc (too verbose for this project size), GetX (rejected — poor testability/anti-patterns).
- **Agent/session:** Claude, initial project setup.