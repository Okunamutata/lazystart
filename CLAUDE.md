# LazyStart — Claude Code Guidelines

## Dependency management

**Always pin Flutter/Dart packages to exact versions** (no `^`, no ranges, no `any`).

```yaml
# Correct
http: 1.6.0

# Wrong
http: ^1.6.0
http: ">=1.3.0 <2.0.0"
```

When upgrading packages:
1. Run `flutter pub outdated` to see what's available.
2. Update each version to the exact latest stable value.
3. Run `flutter pub get` to confirm the full constraint graph resolves before committing.
4. When resolution fails, find the package causing the conflict and cap the conflicting
   packages to their last compatible exact version — document the reason in a comment
   next to the pin.

### Known constraint blocker (as of 2026-05-24)

`objectbox_generator 5.3.2` requires `analyzer >=8.1.1 <11.0.0`, which conflicts with
`mockito >=5.6.5` (needs `analyzer ^13.0.0`).

| Package | Max compatible version | Reason |
|---|---|---|
| `mockito` | 5.6.4 | `objectbox_generator 5.3.2` needs `analyzer <11.0.0`; `mockito >=5.6.5` needs `^13.0.0` |

If `objectbox_generator` is ever updated to accept `analyzer >=13.0.0`, remove this cap.

## Storage — ObjectBox

ObjectBox is the local database. Entities live in `lib/core/database/` and are annotated
with `@Entity()`. After adding or modifying an entity, regenerate the ObjectBox code:

```
dart run build_runner build
```

This produces two files — **commit both**:

- `lib/objectbox.g.dart` — generated Dart bindings and the `openStore()` function
- `lib/objectbox-model.json` — schema history used for safe migrations; must stay in
  version control so ObjectBox can apply incremental upgrades across app updates

> **Warning:** deleting `objectbox-model.json` resets the schema history. ObjectBox
> will treat the existing on-device database as foreign data and may fail to open it.
