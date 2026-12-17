# permission_handler_apple

> **Fork notice**: This repository is a fork of the upstream [Baseflow permission_handler_apple](https://github.com/Baseflow/flutter-permission-handler) 9.4.7 that adds a macOS implementation. The upstream 9.4.7 release only ships an iOS implementation; this fork adds `macos/Classes/` so `permission_handler` works on macOS instead of throwing `MissingPluginException`.
>
> **Usage**: depend on `permission_handler` and point `permission_handler_apple` to this repository through `dependency_overrides`:

```yaml
dependency_overrides:
  permission_handler_apple:
    git:
      url: https://github.com/GunLabs/permission_handler_apple.git
      ref: v0.1.0
```

> **License**: upstream MIT. See [LICENSE](LICENSE) and [AUTHORS](AUTHORS).

---

[![pub package](https://img.shields.io/pub/v/permission_handler_apple.svg)](https://pub.dartlang.org/packages/permission_handler_apple) ![Build status](https://github.com/Baseflow/flutter-permission-handler/workflows/permission_handler_apple/badge.svg?branch=master) [![style: flutter lints](https://img.shields.io/badge/style-flutter_lints-40c4ff.svg)](https://pub.dev/packages/flutter_lints)

The official iOS implementation of the [permission_handler](https://pub.dev/packages/permission_handler) plugin by [Baseflow](https://baseflow.com), forked to add macOS support.

## Usage

Since version 9.1.0 of the [permission_handler](https://pub.dev/packages/permission_handler) plugin this is the endorsed iOS implementation. This means it will automatically be added to your dependencies when you depend on `permission_handler: ^9.1.0` in your applications pubspec.yaml.

More detailed instructions on using the API can be found in the [README.md](https://github.com/Baseflow/flutter-permission-handler/blob/main/permission_handler/README.md) of the [permission_handler](https://pub.dev/packages/permission_handler) package.

## Issues

Please file any issues, bugs, or feature requests as an issue on our [GitHub](https://github.com/Baseflow/flutter-permission-handler/issues) page. Commercial support is available, you can contact us at <hello@baseflow.com>.

## Want to contribute

If you would like to contribute to the plugin (e.g. by improving the documentation, solving a bug, or adding a cool new feature), please carefully review our [contribution guide](https://github.com/Baseflow/flutter-permission-handler/blob/main/CONTRIBUTING.md) and send us your [pull request](https://github.com/Baseflow/flutter-permission-handler/pulls).

## Author

This permission_handler plugin for Flutter is developed by [Baseflow](https://baseflow.com).
