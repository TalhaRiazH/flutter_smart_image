import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'smart_image_config.dart';
import 'smart_image_source.dart';

/// One widget for asset, network, and SVG images.
///
/// Pass a [path] (or use [SmartImage.asset] / [SmartImage.network] /
/// [SmartImage.svg]). Optional [pathAliases] remap logical folders to disk
/// packs — the same idea as `flutter_smart_unused_assets_check`.
///
/// Name **`SmartImage`** is detected as a usage API by unused-asset scanners.
class SmartImage extends StatelessWidget {
  /// Auto-detects asset vs network vs SVG from [path].
  const SmartImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.package,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholder,
    this.errorBuilder,
    this.pathAliases,
    this.forceKind,
    this.gaplessPlayback,
    this.filterQuality = FilterQuality.medium,
    this.matchTextDirection = false,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.headers,
    this.cacheWidth,
    this.cacheHeight,
    this.scale = 1.0,
  });

  /// Force bundle asset loading.
  const SmartImage.asset(
    String path, {
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    Alignment alignment = Alignment.center,
    Color? color,
    BlendMode? colorBlendMode,
    String? package,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    WidgetBuilder? placeholder,
    Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
    Map<String, String>? pathAliases,
    bool? gaplessPlayback,
    FilterQuality filterQuality = FilterQuality.medium,
    bool matchTextDirection = false,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    int? cacheWidth,
    int? cacheHeight,
    double scale = 1.0,
  }) : this(
          key: key,
          path: path,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          color: color,
          colorBlendMode: colorBlendMode,
          package: package,
          semanticLabel: semanticLabel,
          excludeFromSemantics: excludeFromSemantics,
          placeholder: placeholder,
          errorBuilder: errorBuilder,
          pathAliases: pathAliases,
          forceKind: SmartImageSourceKind.asset,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          matchTextDirection: matchTextDirection,
          repeat: repeat,
          centerSlice: centerSlice,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          scale: scale,
        );

  /// Force network loading.
  const SmartImage.network(
    String path, {
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    Alignment alignment = Alignment.center,
    Color? color,
    BlendMode? colorBlendMode,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    WidgetBuilder? placeholder,
    Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
    Map<String, String>? pathAliases,
    bool? gaplessPlayback,
    FilterQuality filterQuality = FilterQuality.medium,
    bool matchTextDirection = false,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    Map<String, String>? headers,
    int? cacheWidth,
    int? cacheHeight,
    double scale = 1.0,
  }) : this(
          key: key,
          path: path,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          color: color,
          colorBlendMode: colorBlendMode,
          semanticLabel: semanticLabel,
          excludeFromSemantics: excludeFromSemantics,
          placeholder: placeholder,
          errorBuilder: errorBuilder,
          pathAliases: pathAliases,
          forceKind: SmartImageSourceKind.network,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          matchTextDirection: matchTextDirection,
          repeat: repeat,
          centerSlice: centerSlice,
          headers: headers,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          scale: scale,
        );

  /// Force SVG rendering (asset or network based on [path]).
  const SmartImage.svg(
    String path, {
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    Alignment alignment = Alignment.center,
    Color? color,
    BlendMode? colorBlendMode,
    String? package,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    WidgetBuilder? placeholder,
    Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
    Map<String, String>? pathAliases,
    Map<String, String>? headers,
  }) : this(
          key: key,
          path: path,
          width: width,
          height: height,
          fit: fit,
          alignment: alignment,
          color: color,
          colorBlendMode: colorBlendMode,
          package: package,
          semanticLabel: semanticLabel,
          excludeFromSemantics: excludeFromSemantics,
          placeholder: placeholder,
          errorBuilder: errorBuilder,
          pathAliases: pathAliases,
          forceKind: SmartImageSourceKind.svg,
          headers: headers,
        );

  /// Asset path, logical aliased path, or `http(s)://` URL.
  final String path;

  /// Image width.
  final double? width;

  /// Image height.
  final double? height;

  /// Box fit (falls back to [SmartImageConfig.fit]).
  final BoxFit? fit;

  /// Alignment inside the box.
  final Alignment alignment;

  /// Color filter / SVG color.
  final Color? color;

  /// Blend mode for [color].
  final BlendMode? colorBlendMode;

  /// Flutter asset package name.
  final String? package;

  /// Semantics label.
  final String? semanticLabel;

  /// Exclude from semantics tree.
  final bool excludeFromSemantics;

  /// Shown while loading (network) or as SVG placeholder.
  final WidgetBuilder? placeholder;

  /// Shown when loading fails.
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  )? errorBuilder;

  /// Extra aliases for this widget (merged over [SmartImageScope]).
  final Map<String, String>? pathAliases;

  /// Force a source kind instead of auto-detect.
  final SmartImageSourceKind? forceKind;

  /// Raster gapless playback.
  final bool? gaplessPlayback;

  /// Raster filter quality.
  final FilterQuality filterQuality;

  /// Mirror for RTL.
  final bool matchTextDirection;

  /// Raster repeat.
  final ImageRepeat repeat;

  /// Nine-patch center slice.
  final Rect? centerSlice;

  /// HTTP headers for network images / SVGs.
  final Map<String, String>? headers;

  /// Decode cache width.
  final int? cacheWidth;

  /// Decode cache height.
  final int? cacheHeight;

  /// Raster scale.
  final double scale;

  @override
  Widget build(BuildContext context) {
    final scope = SmartImageScope.of(context);
    final aliases = <String, String>{
      ...scope.pathAliases,
      ...?pathAliases,
    };
    final resolved = SmartImagePathResolver(pathAliases: aliases).resolve(
      path,
      forceKind: forceKind,
    );
    final boxFit = fit ?? scope.fit;
    final gapless = gaplessPlayback ?? scope.gaplessPlayback;
    final placeholderBuilder = placeholder ?? scope.placeholder;
    final onError = errorBuilder ?? scope.errorBuilder;

    if (resolved.isSvg) {
      return _buildSvg(
        context,
        resolved,
        boxFit,
        placeholderBuilder,
        onError,
      );
    }

    if (resolved.kind == SmartImageSourceKind.network) {
      return Image.network(
        resolved.path,
        key: key,
        width: width,
        height: height,
        fit: boxFit,
        alignment: alignment,
        color: color,
        colorBlendMode: colorBlendMode,
        semanticLabel: semanticLabel,
        excludeFromSemantics: excludeFromSemantics,
        gaplessPlayback: gapless,
        filterQuality: filterQuality,
        matchTextDirection: matchTextDirection,
        repeat: repeat,
        centerSlice: centerSlice,
        headers: headers,
        cacheWidth: cacheWidth,
        cacheHeight: cacheHeight,
        scale: scale,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          if (placeholderBuilder != null) return placeholderBuilder(context);
          return SizedBox(
            width: width,
            height: height,
            child: const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stack) {
          if (onError != null) return onError(context, error, stack);
          return _DefaultError(width: width, height: height);
        },
      );
    }

    return Image.asset(
      resolved.path,
      key: key,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      package: package,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      gaplessPlayback: gapless,
      filterQuality: filterQuality,
      matchTextDirection: matchTextDirection,
      repeat: repeat,
      centerSlice: centerSlice,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      scale: scale,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildSvg(
    BuildContext context,
    SmartImageResolvedSource resolved,
    BoxFit boxFit,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    final colorFilter = color == null
        ? null
        : ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn);

    Widget svgError(BuildContext context, Object error, StackTrace stack) {
      if (onError != null) return onError(context, error, stack);
      return _DefaultError(width: width, height: height);
    }

    if (resolved.kind == SmartImageSourceKind.network) {
      return SvgPicture.network(
        resolved.path,
        width: width,
        height: height,
        fit: boxFit,
        alignment: alignment,
        colorFilter: colorFilter,
        semanticsLabel: semanticLabel,
        excludeFromSemantics: excludeFromSemantics,
        headers: headers,
        placeholderBuilder: placeholderBuilder,
        errorBuilder: svgError,
      );
    }

    return SvgPicture.asset(
      resolved.path,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      colorFilter: colorFilter,
      package: package,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      placeholderBuilder: placeholderBuilder,
      errorBuilder: svgError,
    );
  }
}

class _DefaultError extends StatelessWidget {
  const _DefaultError({this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: const ColoredBox(
        color: Color(0xFFE5E7EB),
        child: Center(
          child: Icon(Icons.broken_image_outlined, color: Color(0xFF9CA3AF)),
        ),
      ),
    );
  }
}
