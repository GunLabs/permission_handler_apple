# permission_handler_apple

Fork of Baseflow `permission_handler_apple` 9.4.7. Upstream ships iOS only. This fork adds `macos/Classes/` so `permission_handler` works on macOS.

Apps depend on `permission_handler` and override this package to the GunLabs git tag.

## Commands

```bash
flutter pub get
flutter analyze --no-pub
flutter test
```

## Boundary

- Keep the upstream iOS API. GunLabs changes belong in the macOS implementation.
- Do not add app permission copy or a GunLabs visual layer.
- Issues in the shared plugin API still belong upstream. File macOS-fork issues on the GunLabs repo.
