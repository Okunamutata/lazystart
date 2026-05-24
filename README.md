# LazyStart

A production-ready Flutter starter template. Uses a custom service locator, sealed-class state management, GoRouter with bottom navigation, Material 3 theming, and ObjectBox. No BLoC.

---

## What you get

- **Custom `Locator`** — lightweight service locator (no GetIt). Lazy/eager singleton registration with disposable tracking.
- **`StateNotifier<T>` / `RepositoryNotifier<T>`** — sealed `Result<T>` states (`Initial`, `Loading`, `Success`, `Failure`, `ExpectedFailure`). UI consumes via `ListenableBuilder`.
- **GoRouter** with `StatefulShellRoute.indexedStack` for bottom-nav tabs. Each tab implements `IBottomTab`.
- **Material 3 theme** — full `ColorScheme` for light and dark modes. SpaceMono font. `ThemeProvider` with `ValueNotifier<ThemeMode>`.
- **`LazyFruitHttpClient`** — `BaseClient` wrapper with `AsyncCache` GET caching and `SocketException → InternetConnectionError` sentinel.
- **ObjectBox** for local persistence. Generated `objectbox.g.dart` excluded from the template; run `make runner` after generation.
- **Feature flags stub** — `FFHandler` + `FeatureFlags` enum ready for your flag provider.
- **`Makefile`** — `make all`, `make dev`, `make prod`, `make runner`, `make analyze`, `make test`.

---

## Requirements

- Flutter ≥ 3.x, Dart ≥ 3.0
- [Mason CLI](https://docs.brickhub.dev) installed globally

```bash
dart pub global activate mason_cli
```

---

## Generate a new project

### 1 — Add the brick (one-time per machine)

**From GitHub (recommended):**
```bash
mason add lazystart --git-url https://github.com/YOUR_USERNAME/lazystart --git-path .
```

**From a local clone:**
```bash
mason add lazystart --path /path/to/lazystart
```

### 2 — Create your project

```bash
mason make lazystart --output-dir ~/StudioProjects
```

Mason prompts for three values:

| Variable | Description | Example |
|---|---|---|
| `name` | Project name (snake_case) | `my_app` |
| `org` | Reverse-domain org | `com.example` |
| `description` | Short app description | `A new app.` |

The `post_gen` hook runs `flutter create --org <org> --project-name <name> .` automatically to generate the platform directories (android, ios, macos, linux, windows, web).

### 3 — First run

```bash
cd ~/StudioProjects/my_app

# Create .env/dev.json with your config
mkdir .env
cat > .env/dev.json <<'EOF'
{
  "API_URL": "https://api.example.com",
  "APP_NAME": "MyApp",
  "ENVIRONMENT": "dev",
  "IS_TEST": false
}
EOF

make get        # flutter pub get
make runner     # generate objectbox + json_serializable code
make dev        # run with dev env
```

---

## Environment variables

The app reads env vars from `--dart-define-from-file`. Create `.env/dev.json` and `.env/prod.json` (not committed):

```json
{
  "API_URL": "https://api.example.com",
  "APP_NAME": "MyApp",
  "ENVIRONMENT": "dev",
  "IS_TEST": false
}
```

---

## Architecture

```
lib/
├── core/
│   ├── apis/                 # Base API client (LazyFruitServerClient)
│   ├── database/             # ObjectBox setup + model entries
│   ├── dependency_injection/ # Locator registration (di.dart)
│   └── repositories/         # Shared state repositories
├── features/                 # Feature modules
│   └── <feature>/
│       ├── data/
│       ├── domain/use_cases/
│       └── presentation/screens/
├── packages/
│   ├── go_router/            # Router + IBottomTab + StatefulShellRoute
│   ├── http_client/          # LazyFruitHttpClient
│   ├── patterns/
│   │   ├── locator/          # Locator singleton
│   │   └── repository/       # RepositoryNotifier base
│   ├── state_management/     # StateNotifier + Result<T>
│   └── styles/               # ThemeProvider + M3 ColorSchemes
└── widgets/                  # Shared UI components
```

### State management flow

```
Repository (RepositoryNotifier<T>)
  └── fetchState()              → sets Result<T> state
        ↓
UI (ListenableBuilder)
  └── result.when(
        initial: ...,
        loading: ...,
        success: (data) => ...,
        failure: ...,
        expectedFailure: ...,
      )
```

### Adding a new feature

1. Create `lib/features/<feature>/` with `data/`, `domain/use_cases/`, `presentation/screens/`.
2. Register any services in `lib/core/dependency_injection/di.dart`.
3. Add a route in `lib/packages/go_router/router.dart` (or a new `IBottomTab` for a nav tab).

---

## Repo layout

```
lazystart/
├── brick.yaml          ← Mason metadata + variable definitions
├── hooks/
│   ├── pubspec.yaml
│   └── post_gen.dart   ← Runs flutter create for platform dirs
├── __brick__/          ← Template files with {{name}} placeholders
│   ├── pubspec.yaml
│   ├── Makefile
│   ├── analysis_options.yaml
│   ├── assets/
│   └── lib/            ← Mirrors the real lib/ with {{vars}}
└── lib/                ← The real runnable app (source of truth)
```

When the architecture evolves in `lib/`, propagate diffs to `__brick__/lib/`.

---

## License

MIT
