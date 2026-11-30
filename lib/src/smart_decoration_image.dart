import 'package:flutter/painting.dart';

import 'loaders/file_image_loader.dart'
    if (dart.library.html) 'loaders/file_image_loader_stub.dart' as file_loader;
import 'smart_image_source.dart';

/// Builds a [DecorationImage] from the same path rules as [SmartImage].
///
/// Supports asset, network, and `file:` rasters (not SVG — use [SmartImage]).
DecorationImage smartDecorationImage(
  String path, {
  Map<String, String> pathAliases = const {},
  BoxFit fit = BoxFit.cover,
  AlignmentGeometry alignment = Alignment.center,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  Rect? centerSlice,
  double scale = 1.0,
  double opacity = 1.0,
  FilterQuality filterQuality = FilterQuality.medium,
  bool invertColors = false,
  bool isAntiAlias = false,
  bool matchTextDirection = false,
  String? package,
  Map<String, String>? headers,
  ColorFilter? colorFilter,
  ImageErrorListener? onError,
}) {
  final resolved =
      SmartImagePathResolver(pathAliases: pathAliases).resolve(path);
  if (resolved.isSvg) {
    throw ArgumentError.value(
      path,
      'path',
      'smartDecorationImage does not support SVG; use SmartImage instead.',
    );
  }

  final ImageProvider provider;
  switch (resolved.kind) {
    case SmartImageSourceKind.network:
    case SmartImageSourceKind.cachedNetwork:
      provider = NetworkImage(resolved.path, scale: scale, headers: headers);
    case SmartImageSourceKind.file:
      provider = file_loader.fileImageProvider(resolved.path, scale: scale);
    case SmartImageSourceKind.asset:
    case SmartImageSourceKind.svg:
    case SmartImageSourceKind.memory:
    case SmartImageSourceKind.svgString:
    case SmartImageSourceKind.provider:
      provider = AssetImage(resolved.path, package: package);
  }

  return DecorationImage(
    image: provider,
    onError: onError,
    colorFilter: colorFilter,
    fit: fit,
    alignment: alignment,
    centerSlice: centerSlice,
    repeat: repeat,
    matchTextDirection: matchTextDirection,
    scale: scale,
    opacity: opacity,
    filterQuality: filterQuality,
    invertColors: invertColors,
    isAntiAlias: isAntiAlias,
  );
}
