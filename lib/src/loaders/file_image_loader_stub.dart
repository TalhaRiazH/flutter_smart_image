import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

Never _unsupported() => throw UnsupportedError(
      'Filesystem images are not supported on web / WASM.',
    );

/// Web stub.
Widget loadRasterFile({
  required String path,
  Key? key,
  double? width,
  double? height,
  BoxFit? fit,
  AlignmentGeometry alignment = Alignment.center,
  Color? color,
  BlendMode? colorBlendMode,
  String? semanticLabel,
  bool excludeFromSemantics = false,
  bool gaplessPlayback = false,
  FilterQuality filterQuality = FilterQuality.medium,
  bool matchTextDirection = false,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  Rect? centerSlice,
  int? cacheWidth,
  int? cacheHeight,
  double scale = 1.0,
  bool isAntiAlias = false,
  Animation<double>? opacity,
  ImageErrorWidgetBuilder? errorBuilder,
}) =>
    _unsupported();

/// Web stub.
Widget loadSvgFile({
  required String path,
  double? width,
  double? height,
  BoxFit fit = BoxFit.contain,
  AlignmentGeometry alignment = Alignment.center,
  ColorFilter? colorFilter,
  String? semanticsLabel,
  bool excludeFromSemantics = false,
  WidgetBuilder? placeholderBuilder,
  SvgErrorWidgetBuilder? errorBuilder,
}) =>
    _unsupported();

/// Web stub.
ImageProvider fileImageProvider(String path, {double scale = 1.0}) =>
    _unsupported();
