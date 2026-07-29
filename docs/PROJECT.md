# PROJECT.md

> Stable reference info. Update rarely — only when the fundamentals change.

## App Summary
- **Name:**
- **What it does:**
- **Target users:**

## Tech Stack
- **Flutter version:**
- **Dart version:**
- **State management:** (e.g. Riverpod / Bloc / Provider — pick one, don't mix)
- **Backend:** (e.g. Firebase / custom REST / Supabase)
- **Database / storage:**
- **Navigation:** (e.g. go_router)
- **DI:** (e.g. get_it, riverpod providers)

## Key Packages (committed — don't swap without a DECISIONS.md entry)
- 
- 
- 

## Folder Structure Convention
```
lib/
  core/          # shared utils, constants, theming
  features/
    feature_name/
      data/
      domain/
      presentation/
  ...
```

## Naming Conventions
- Files: snake_case
- Classes: PascalCase
- Providers/blocs: <FeatureName>Provider / <FeatureName>Bloc
- (add your own rules here)

## Environments
- Dev / staging / prod flavor setup:
- Env variable handling:
