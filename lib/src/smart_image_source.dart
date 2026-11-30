/// How [SmartImage] should load a source.
enum SmartImageSourceKind {
  /// Bundle asset (`Image.asset` / `SvgPicture.asset`).
  asset,

  /// Remote URL (`Image.network` / `SvgPicture.network`).
  network,

  /// Disk-cached remote URL (`CachedNetworkImage`).
  cachedNetwork,

  /// Local filesystem (`Image.file` / `SvgPicture.file`).
  file,

  /// Encoded bytes (`Image.memory` / `SvgPicture.memory`).
  memory,

  /// Inline SVG markup (`SvgPicture.string`).
  svgString,

  /// Custom [ImageProvider] (`Image` widget).
  provider,

  /// Explicit SVG path mode (asset or network based on path).
  svg,
}

/// Resolved load plan for a path string.
class SmartImageResolvedSource {
  /// Creates a resolved source.
  const SmartImageResolvedSource({
    required this.kind,
    required this.path,
    required this.isSvg,
  });

  /// Load strategy.
  final SmartImageSourceKind kind;

  /// Path after alias remapping (and trimming).
  final String path;

  /// Whether an SVG renderer should be used.
  final bool isSvg;
}

/// Resolves raw paths into asset / network / SVG plans.
class SmartImagePathResolver {
  /// Creates a resolver with optional [pathAliases].
  const SmartImagePathResolver({this.pathAliases = const {}});

  /// Logical prefix → physical prefix (same idea as unused-assets scanners).
  ///
  /// Example: `{ 'assets/images/': 'assets/bundled_media/' }`.
  final Map<String, String> pathAliases;

  /// Apply aliases then classify [raw].
  SmartImageResolvedSource resolve(
    String raw, {
    SmartImageSourceKind? forceKind,
    bool useDiskCache = false,
  }) {
    final path = applyAliases(_normalize(raw));
    final lower = path.toLowerCase();
    final looksNetwork = lower.startsWith('http://') ||
        lower.startsWith('https://') ||
        lower.startsWith('data:');
    final looksSvg = lower.split('?').first.endsWith('.svg');
    final looksFile = lower.startsWith('file:') ||
        (forceKind == SmartImageSourceKind.file);

    if (forceKind == SmartImageSourceKind.cachedNetwork ||
        (forceKind == null && looksNetwork && useDiskCache && !looksSvg)) {
      return SmartImageResolvedSource(
        kind: SmartImageSourceKind.cachedNetwork,
        path: path,
        isSvg: looksSvg,
      );
    }

    if (forceKind == SmartImageSourceKind.network ||
        (forceKind == null && looksNetwork)) {
      return SmartImageResolvedSource(
        kind: SmartImageSourceKind.network,
        path: path,
        isSvg: forceKind == SmartImageSourceKind.svg || looksSvg,
      );
    }

    if (forceKind == SmartImageSourceKind.svg) {
      return SmartImageResolvedSource(
        kind: looksNetwork
            ? SmartImageSourceKind.network
            : SmartImageSourceKind.asset,
        path: path,
        isSvg: true,
      );
    }

    if (forceKind == SmartImageSourceKind.file || looksFile) {
      final filePath = path.startsWith('file:')
          ? Uri.parse(path).toFilePath()
          : path;
      return SmartImageResolvedSource(
        kind: SmartImageSourceKind.file,
        path: filePath,
        isSvg: looksSvg,
      );
    }

    if (forceKind == SmartImageSourceKind.asset || !looksNetwork) {
      return SmartImageResolvedSource(
        kind: SmartImageSourceKind.asset,
        path: path,
        isSvg: looksSvg,
      );
    }

    return SmartImageResolvedSource(
      kind: useDiskCache
          ? SmartImageSourceKind.cachedNetwork
          : SmartImageSourceKind.network,
      path: path,
      isSvg: looksSvg,
    );
  }

  /// Remap [path] using [pathAliases] (longest prefix wins).
  String applyAliases(String path) {
    if (pathAliases.isEmpty) return path;
    final entries = pathAliases.entries.toList()
      ..sort((a, b) => b.key.length.compareTo(a.key.length));
    for (final e in entries) {
      final logical = e.key.replaceAll('\\', '/');
      final physical = e.value.replaceAll('\\', '/');
      if (path.startsWith(logical)) {
        return '$physical${path.substring(logical.length)}';
      }
    }
    return path;
  }

  String _normalize(String raw) {
    var path = raw.replaceAll('\\', '/').trim();
    while (path.startsWith('./')) {
      path = path.substring(2);
    }
    return path;
  }
}
