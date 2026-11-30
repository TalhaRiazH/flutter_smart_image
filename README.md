# flutter_smart_image

**One widget** for Flutter images: asset, network, and SVG — with **path aliases**, placeholders, and error UI.

Use `SmartImage(path: …)` anywhere you’d use `Image.asset` / `Image.network` / `SvgPicture`. The name is picked up by unused-asset scanners (`flutter_smart_unused_assets_check`) as a real loader API.

## Install

```bash
flutter pub add flutter_smart_image
```

## Quick start

```dart
import 'package:flutter_smart_image/flutter_smart_image.dart';

// Auto-detect: asset / https / .svg
SmartImage(path: 'assets/images/logo.png', width: 64, height: 64);

SmartImage(path: 'https://example.com/hero.webp', fit: BoxFit.cover);

SmartImage(path: 'assets/icons/star.svg', width: 24, height: 24);

// Explicit
SmartImage.asset('assets/images/logo.png');
SmartImage.network('https://example.com/a.png');
SmartImage.svg('assets/icons/star.svg');
```

## Path aliases (asset packs)

Same idea as unused-assets `path_aliases`: Dart keeps logical paths; disk may differ.

```dart
SmartImageScope(
  config: const SmartImageConfig(
    pathAliases: {
      'assets/images/': 'assets/bundled_media/',
    },
  ),
  child: MaterialApp(
    home: Scaffold(
      body: SmartImage(
        path: 'assets/images/games/memory.png',
        // loads assets/bundled_media/games/memory.png
      ),
    ),
  ),
);
```

Or per widget:

```dart
SmartImage(
  path: 'assets/images/logo.png',
  pathAliases: {'assets/images/': 'assets/bundled_media/'},
);
```

## Placeholder & error UI

```dart
SmartImage(
  path: url,
  placeholder: (_) => const CircularProgressIndicator(),
  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
);
```

Defaults can live on `SmartImageScope` / `SmartImageConfig`.

## With unused-asset scanning

```yaml
# unused_assets.yaml
usage_apis:
  - SmartImage
path_aliases:
  assets/images/: assets/bundled_media/
```

`SmartImage` is also included in recent built-in heuristics of
`flutter_smart_unused_assets_check`.

## Author

Talha Riaz  
[https://www.linkedin.com/in/talha-riaz-7a21a8219/](https://www.linkedin.com/in/talha-riaz-7a21a8219/)

## License

MIT
