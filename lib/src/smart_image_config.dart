import 'package:flutter/widgets.dart';

import 'smart_image_source.dart';

/// Shared defaults for [SmartImage] via [SmartImageScope].
class SmartImageConfig {
  /// Creates shared image options.
  const SmartImageConfig({
    this.pathAliases = const {},
    this.placeholder,
    this.errorBuilder,
    this.fit = BoxFit.contain,
    this.gaplessPlayback = true,
  });

  /// Logical → physical asset path prefixes.
  final Map<String, String> pathAliases;

  /// Default placeholder while loading / before decode.
  final WidgetBuilder? placeholder;

  /// Default error UI when a load fails.
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  )? errorBuilder;

  /// Default box fit.
  final BoxFit fit;

  /// Passed to raster [Image] widgets.
  final bool gaplessPlayback;

  /// Merge [overlay] on top of this config.
  SmartImageConfig merge(SmartImageConfig overlay) {
    return SmartImageConfig(
      pathAliases: {...pathAliases, ...overlay.pathAliases},
      placeholder: overlay.placeholder ?? placeholder,
      errorBuilder: overlay.errorBuilder ?? errorBuilder,
      fit: overlay.fit,
      gaplessPlayback: overlay.gaplessPlayback,
    );
  }

  /// Resolver using this config's aliases.
  SmartImagePathResolver get resolver =>
      SmartImagePathResolver(pathAliases: pathAliases);
}

/// Provides [SmartImageConfig] to descendant [SmartImage] widgets.
class SmartImageScope extends InheritedWidget {
  /// Wraps [child] with [config].
  const SmartImageScope({
    super.key,
    required this.config,
    required super.child,
  });

  /// Shared defaults.
  final SmartImageConfig config;

  /// Nearest config, or an empty default.
  static SmartImageConfig of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<SmartImageScope>();
    return scope?.config ?? const SmartImageConfig();
  }

  /// Nearest config without registering a dependency.
  static SmartImageConfig? maybeOf(BuildContext context) {
    return context
        .getInheritedWidgetOfExactType<SmartImageScope>()
        ?.config;
  }

  @override
  bool updateShouldNotify(SmartImageScope oldWidget) =>
      config != oldWidget.config;
}
