# flutter_smart_image

**One widget** for Flutter images — asset, network, disk-cached network, file,
memory, SVG (path / string / bytes), custom `ImageProvider`, fade-in, and
`DecorationImage` helpers — with **path aliases**, placeholders, and error UI.

Use `SmartImage(path: …)` anywhere you’d use `Image.*` / `SvgPicture.*` /
`CachedNetworkImage`. The name is picked up by unused-asset scanners
(`flutter_smart_unused_assets_check`) as a real loader API.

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
SmartImage.cachedNetwork('https://example.com/a.png'); // disk cache
SmartImage.svg('assets/icons/star.svg');
SmartImage.file('/tmp/photo.png'); // not on web
SmartImage.memory(bytes);
SmartImage.svgString('<svg …></svg>');
SmartImage.svgMemory(svgBytes);
SmartImage.provider(NetworkImage(url));
SmartImage.fadeIn(
  path: url,
  fadePlaceholder: const AssetImage('assets/images/placeholder.png'),
);

// BoxDecoration
Container(
  decoration: BoxDecoration(
    image: smartDecorationImage('assets/images/bg.png', fit: BoxFit.cover),
  ),
);
```

## Path aliases (asset packs)

```dart
SmartImageScope(
  config: const SmartImageConfig(
    pathAliases: {
      'assets/images/': 'assets/bundled_media/',
    },
    useDiskCache: true, // network rasters → CachedNetworkImage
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

## Placeholder & error UI

```dart
SmartImage(
  path: url,
  placeholder: (_) => const CircularProgressIndicator(),
  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
);
```

## Coverage map

| Flutter / package API | SmartImage |
|----------------------|------------|
| `Image.asset` | `.asset` / auto path |
| `Image.network` | `.network` / auto URL |
| `CachedNetworkImage` | `.cachedNetwork` / `useDiskCache` |
| `Image.file` | `.file` (path string) |
| `Image.memory` | `.memory` |
| `Image` + provider | `.provider` |
| `FadeInImage` | `.fadeIn` |
| `DecorationImage` | `smartDecorationImage` |
| `SvgPicture.asset` / `.network` | `.svg` / `.svg` + URL / auto `.svg` |
| `SvgPicture.file` | `.file` with `.svg` |
| `SvgPicture.string` | `.svgString` |
| `SvgPicture.memory` | `.svgMemory` |

## With unused-asset scanning

```yaml
# unused_assets.yaml
usage_apis:
  - SmartImage
path_aliases:
  assets/images/: assets/bundled_media/
```

## Author

Talha Riaz  
[https://www.linkedin.com/in/talha-riaz-7a21a8219/](https://www.linkedin.com/in/talha-riaz-7a21a8219/)

## License

MIT
