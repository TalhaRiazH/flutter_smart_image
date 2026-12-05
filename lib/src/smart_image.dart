import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'loaders/file_image_loader_stub.dart'
    if (dart.library.io) 'loaders/file_image_loader.dart' as file_loader;
import 'smart_image_config.dart';
import 'smart_image_source.dart';

/// One widget for Flutter images: asset, network, disk-cached network, file,
/// memory, SVG (path / string / file / memory), custom [ImageProvider], and
/// optional fade-in.
///
/// Pass a [path] (or use named constructors). Optional [pathAliases] remap
/// logical folders to disk packs — same idea as
/// `flutter_smart_unused_assets_check`.
///
/// Name **`SmartImage`** is detected as a usage API by unused-asset scanners.
class SmartImage extends StatelessWidget {
  /// Auto-detects asset vs network vs SVG from [path].
  const SmartImage({
    super.key,
    required String this.path,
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
    this.useDiskCache,
    this.fadeInDuration,
    this.fadePlaceholder,
    this.isAntiAlias = false,
    this.opacity,
  })  : bytes = null,
        svgMarkup = null,
        imageProvider = null,
        _input = _SmartImageInput.path;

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
    Duration? fadeInDuration,
    ImageProvider? fadePlaceholder,
    bool isAntiAlias = false,
    Animation<double>? opacity,
  }) : this._(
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
          fadeInDuration: fadeInDuration,
          fadePlaceholder: fadePlaceholder,
          isAntiAlias: isAntiAlias,
          opacity: opacity,
          input: _SmartImageInput.path,
        );

  /// Force network loading ([Image.network], memory cache only).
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
    Duration? fadeInDuration,
    ImageProvider? fadePlaceholder,
    bool isAntiAlias = false,
    Animation<double>? opacity,
  }) : this._(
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
          useDiskCache: false,
          fadeInDuration: fadeInDuration,
          fadePlaceholder: fadePlaceholder,
          isAntiAlias: isAntiAlias,
          opacity: opacity,
          input: _SmartImageInput.path,
        );

  /// Disk-cached network raster ([CachedNetworkImage]).
  const SmartImage.cachedNetwork(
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
    FilterQuality filterQuality = FilterQuality.medium,
    bool matchTextDirection = false,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Map<String, String>? headers,
    int? cacheWidth,
    int? cacheHeight,
    double scale = 1.0,
  }) : this._(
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
          forceKind: SmartImageSourceKind.cachedNetwork,
          filterQuality: filterQuality,
          matchTextDirection: matchTextDirection,
          repeat: repeat,
          headers: headers,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          scale: scale,
          useDiskCache: true,
          input: _SmartImageInput.path,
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
  }) : this._(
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
          input: _SmartImageInput.path,
        );

  /// Local filesystem path (raster or `.svg`). Not supported on web.
  ///
  /// Equivalent to [Image.file] / [SvgPicture.file] with `File(path)`.
  const SmartImage.file(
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
    bool? gaplessPlayback,
    FilterQuality filterQuality = FilterQuality.medium,
    bool matchTextDirection = false,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    int? cacheWidth,
    int? cacheHeight,
    double scale = 1.0,
    bool isAntiAlias = false,
    Animation<double>? opacity,
  }) : this._(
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
          forceKind: SmartImageSourceKind.file,
          gaplessPlayback: gaplessPlayback,
          filterQuality: filterQuality,
          matchTextDirection: matchTextDirection,
          repeat: repeat,
          centerSlice: centerSlice,
          cacheWidth: cacheWidth,
          cacheHeight: cacheHeight,
          scale: scale,
          isAntiAlias: isAntiAlias,
          opacity: opacity,
          input: _SmartImageInput.file,
        );

  /// Encoded image bytes ([Image.memory]). For SVG bytes use [SmartImage.svgMemory].
  const SmartImage.memory(
    this.bytes, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholder,
    this.errorBuilder,
    this.gaplessPlayback,
    this.filterQuality = FilterQuality.medium,
    this.matchTextDirection = false,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.cacheWidth,
    this.cacheHeight,
    this.scale = 1.0,
    this.fadeInDuration,
    this.fadePlaceholder,
    this.isAntiAlias = false,
    this.opacity,
  })  : path = null,
        svgMarkup = null,
        imageProvider = null,
        package = null,
        pathAliases = null,
        forceKind = SmartImageSourceKind.memory,
        headers = null,
        useDiskCache = null,
        _input = _SmartImageInput.bytes;

  /// Inline SVG markup ([SvgPicture.string]).
  const SmartImage.svgString(
    String svg, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholder,
    this.errorBuilder,
  })  : path = null,
        bytes = null,
        svgMarkup = svg,
        imageProvider = null,
        package = null,
        pathAliases = null,
        forceKind = SmartImageSourceKind.svgString,
        gaplessPlayback = null,
        filterQuality = FilterQuality.medium,
        matchTextDirection = false,
        repeat = ImageRepeat.noRepeat,
        centerSlice = null,
        headers = null,
        cacheWidth = null,
        cacheHeight = null,
        scale = 1.0,
        useDiskCache = null,
        fadeInDuration = null,
        fadePlaceholder = null,
        isAntiAlias = false,
        opacity = null,
        _input = _SmartImageInput.svgString;

  /// SVG from encoded bytes ([SvgPicture.memory]).
  const SmartImage.svgMemory(
    this.bytes, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholder,
    this.errorBuilder,
  })  : path = null,
        svgMarkup = null,
        imageProvider = null,
        package = null,
        pathAliases = null,
        forceKind = SmartImageSourceKind.memory,
        gaplessPlayback = null,
        filterQuality = FilterQuality.medium,
        matchTextDirection = false,
        repeat = ImageRepeat.noRepeat,
        centerSlice = null,
        headers = null,
        cacheWidth = null,
        cacheHeight = null,
        scale = 1.0,
        useDiskCache = null,
        fadeInDuration = null,
        fadePlaceholder = null,
        isAntiAlias = false,
        opacity = null,
        _input = _SmartImageInput.svgBytes;

  /// Custom [ImageProvider] ([Image] widget).
  const SmartImage.provider(
    this.imageProvider, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.placeholder,
    this.errorBuilder,
    this.gaplessPlayback,
    this.filterQuality = FilterQuality.medium,
    this.matchTextDirection = false,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.isAntiAlias = false,
    this.opacity,
  })  : path = null,
        bytes = null,
        svgMarkup = null,
        package = null,
        pathAliases = null,
        forceKind = SmartImageSourceKind.provider,
        headers = null,
        cacheWidth = null,
        cacheHeight = null,
        scale = 1.0,
        useDiskCache = null,
        fadeInDuration = null,
        fadePlaceholder = null,
        _input = _SmartImageInput.provider;

  /// Fade-in from a placeholder provider into a path-based image.
  const SmartImage.fadeIn({
    super.key,
    required String this.path,
    required ImageProvider this.fadePlaceholder,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.package,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.errorBuilder,
    this.pathAliases,
    this.forceKind,
    this.filterQuality = FilterQuality.medium,
    this.matchTextDirection = false,
    this.repeat = ImageRepeat.noRepeat,
    this.headers,
    this.cacheWidth,
    this.cacheHeight,
    this.scale = 1.0,
    this.useDiskCache,
    Duration this.fadeInDuration = const Duration(milliseconds: 300),
    this.isAntiAlias = false,
  })  : bytes = null,
        svgMarkup = null,
        imageProvider = null,
        placeholder = null,
        gaplessPlayback = null,
        centerSlice = null,
        opacity = null,
        _input = _SmartImageInput.path;

  const SmartImage._({
    super.key,
    this.path,
    this.bytes,
    this.svgMarkup,
    this.imageProvider,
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
    this.useDiskCache,
    this.fadeInDuration,
    this.fadePlaceholder,
    this.isAntiAlias = false,
    this.opacity,
    required this._input,
  });

  /// Asset path, logical aliased path, `http(s)://` URL, or filesystem path.
  final String? path;

  /// Encoded bytes (raster or SVG memory).
  final Uint8List? bytes;

  /// Inline SVG markup.
  final String? svgMarkup;

  /// Custom image provider.
  final ImageProvider? imageProvider;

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

  /// Override disk-cache for network rasters.
  final bool? useDiskCache;

  /// Fade-in duration (`Duration.zero` disables).
  final Duration? fadeInDuration;

  /// Placeholder provider for fade-in.
  final ImageProvider? fadePlaceholder;

  /// Raster anti-alias.
  final bool isAntiAlias;

  /// Raster opacity animation.
  final Animation<double>? opacity;

  final _SmartImageInput _input;

  @override
  Widget build(BuildContext context) {
    final scope = SmartImageScope.of(context);
    final boxFit = fit ?? scope.fit;
    final gapless = gaplessPlayback ?? scope.gaplessPlayback;
    final placeholderBuilder = placeholder ?? scope.placeholder;
    final onError = errorBuilder ?? scope.errorBuilder;
    final diskCache = useDiskCache ?? scope.useDiskCache;
    final fadeDuration = fadeInDuration ?? scope.fadeInDuration;

    switch (_input) {
      case _SmartImageInput.svgString:
        return _buildSvgString(boxFit, placeholderBuilder, onError);
      case _SmartImageInput.svgBytes:
        return _buildSvgMemory(boxFit, placeholderBuilder, onError);
      case _SmartImageInput.bytes:
        return _buildMemory(boxFit, gapless, onError, fadeDuration);
      case _SmartImageInput.provider:
        return _buildProvider(boxFit, gapless, onError);
      case _SmartImageInput.file:
        return _buildFilePath(
          path!,
          boxFit,
          gapless,
          placeholderBuilder,
          onError,
        );
      case _SmartImageInput.path:
        return _buildPath(
          scope,
          boxFit,
          gapless,
          placeholderBuilder,
          onError,
          diskCache,
          fadeDuration,
        );
    }
  }

  Widget _buildPath(
    SmartImageConfig scope,
    BoxFit boxFit,
    bool gapless,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
    bool diskCache,
    Duration fadeDuration,
  ) {
    final aliases = <String, String>{
      ...scope.pathAliases,
      ...?pathAliases,
    };
    final resolved = SmartImagePathResolver(pathAliases: aliases).resolve(
      path!,
      forceKind: forceKind,
      useDiskCache: diskCache,
    );

    if (resolved.isSvg) {
      return _buildSvgPath(
        resolved,
        boxFit,
        placeholderBuilder,
        onError,
      );
    }

    if (fadeDuration > Duration.zero && fadePlaceholder != null) {
      return _buildFadeIn(resolved, boxFit, onError, fadeDuration);
    }

    if (resolved.kind == SmartImageSourceKind.cachedNetwork) {
      return _buildCachedNetwork(resolved, boxFit, placeholderBuilder, onError);
    }

    if (resolved.kind == SmartImageSourceKind.network) {
      return _buildNetwork(
        resolved,
        boxFit,
        gapless,
        placeholderBuilder,
        onError,
      );
    }

    if (resolved.kind == SmartImageSourceKind.file) {
      return _buildFilePath(
        resolved.path,
        boxFit,
        gapless,
        placeholderBuilder,
        onError,
      );
    }

    return _buildAsset(resolved, boxFit, gapless, onError);
  }

  Widget _buildFadeIn(
    SmartImageResolvedSource resolved,
    BoxFit boxFit,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
    Duration fadeDuration,
  ) {
    final ImageProvider image;
    if (resolved.kind == SmartImageSourceKind.network ||
        resolved.kind == SmartImageSourceKind.cachedNetwork) {
      image = NetworkImage(resolved.path, scale: scale, headers: headers);
    } else if (resolved.kind == SmartImageSourceKind.file) {
      image = file_loader.fileImageProvider(resolved.path, scale: scale);
    } else {
      image = AssetImage(resolved.path, package: package);
    }

    return FadeInImage(
      placeholder: fadePlaceholder!,
      image: image,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      matchTextDirection: matchTextDirection,
      filterQuality: filterQuality,
      fadeInDuration: fadeDuration,
      fadeOutDuration: fadeDuration,
      imageErrorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildCachedNetwork(
    SmartImageResolvedSource resolved,
    BoxFit boxFit,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    return CachedNetworkImage(
      imageUrl: resolved.path,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      httpHeaders: headers,
      memCacheWidth: cacheWidth,
      memCacheHeight: cacheHeight,
      filterQuality: filterQuality,
      matchTextDirection: matchTextDirection,
      repeat: repeat,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: placeholderBuilder == null
          ? (context, url) => SizedBox(
                width: width,
                height: height,
                child: const Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
          : (context, url) => placeholderBuilder(context),
      errorWidget: (context, url, error) {
        if (onError != null) return onError(context, error, null);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildNetwork(
    SmartImageResolvedSource resolved,
    BoxFit boxFit,
    bool gapless,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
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
      isAntiAlias: isAntiAlias,
      opacity: opacity,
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

  Widget _buildAsset(
    SmartImageResolvedSource resolved,
    BoxFit boxFit,
    bool gapless,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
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
      isAntiAlias: isAntiAlias,
      opacity: opacity,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildMemory(
    BoxFit boxFit,
    bool gapless,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
    Duration fadeDuration,
  ) {
    if (fadeDuration > Duration.zero && fadePlaceholder != null) {
      return FadeInImage(
        placeholder: fadePlaceholder!,
        image: MemoryImage(bytes!, scale: scale),
        width: width,
        height: height,
        fit: boxFit,
        alignment: alignment,
        matchTextDirection: matchTextDirection,
        filterQuality: filterQuality,
        fadeInDuration: fadeDuration,
        fadeOutDuration: fadeDuration,
        imageErrorBuilder: (context, error, stack) {
          if (onError != null) return onError(context, error, stack);
          return _DefaultError(width: width, height: height);
        },
      );
    }

    return Image.memory(
      bytes!,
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
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      scale: scale,
      isAntiAlias: isAntiAlias,
      opacity: opacity,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildProvider(
    BoxFit boxFit,
    bool gapless,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    return Image(
      image: imageProvider!,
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
      isAntiAlias: isAntiAlias,
      opacity: opacity,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildFilePath(
    String filePath,
    BoxFit boxFit,
    bool gapless,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    final lower = filePath.toLowerCase();
    final isSvg = lower.split('?').first.endsWith('.svg');

    if (isSvg) {
      final colorFilter = color == null
          ? null
          : ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn);
      return file_loader.loadSvgFile(
        path: filePath,
        width: width,
        height: height,
        fit: boxFit,
        alignment: alignment,
        colorFilter: colorFilter,
        semanticsLabel: semanticLabel,
        excludeFromSemantics: excludeFromSemantics,
        placeholderBuilder: placeholderBuilder,
        errorBuilder: (context, error, stack) {
          if (onError != null) return onError(context, error, stack);
          return _DefaultError(width: width, height: height);
        },
      );
    }

    return file_loader.loadRasterFile(
      path: filePath,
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
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      scale: scale,
      isAntiAlias: isAntiAlias,
      opacity: opacity,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildSvgPath(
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

    if (resolved.kind == SmartImageSourceKind.network ||
        resolved.kind == SmartImageSourceKind.cachedNetwork) {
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

    if (resolved.kind == SmartImageSourceKind.file) {
      return file_loader.loadSvgFile(
        path: resolved.path,
        width: width,
        height: height,
        fit: boxFit,
        alignment: alignment,
        colorFilter: colorFilter,
        semanticsLabel: semanticLabel,
        excludeFromSemantics: excludeFromSemantics,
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

  Widget _buildSvgString(
    BoxFit boxFit,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    final colorFilter = color == null
        ? null
        : ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn);
    return SvgPicture.string(
      svgMarkup!,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      colorFilter: colorFilter,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      placeholderBuilder: placeholderBuilder,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }

  Widget _buildSvgMemory(
    BoxFit boxFit,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext, Object, StackTrace?)? onError,
  ) {
    final colorFilter = color == null
        ? null
        : ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn);
    return SvgPicture.memory(
      bytes!,
      width: width,
      height: height,
      fit: boxFit,
      alignment: alignment,
      colorFilter: colorFilter,
      semanticsLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      placeholderBuilder: placeholderBuilder,
      errorBuilder: (context, error, stack) {
        if (onError != null) return onError(context, error, stack);
        return _DefaultError(width: width, height: height);
      },
    );
  }
}

enum _SmartImageInput {
  path,
  file,
  bytes,
  svgString,
  svgBytes,
  provider,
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
