import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// IO implementation for filesystem images.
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
}) {
  return Image.file(
    File(path),
    key: key,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    color: color,
    colorBlendMode: colorBlendMode,
    semanticLabel: semanticLabel,
    excludeFromSemantics: excludeFromSemantics,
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
    errorBuilder: errorBuilder,
  );
}

/// IO implementation for filesystem SVGs.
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
}) {
  return SvgPicture.file(
    File(path),
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    colorFilter: colorFilter,
    semanticsLabel: semanticsLabel,
    excludeFromSemantics: excludeFromSemantics,
    placeholderBuilder: placeholderBuilder,
    errorBuilder: errorBuilder,
  );
}

/// Creates a [FileImage] for decoration / providers.
ImageProvider fileImageProvider(String path, {double scale = 1.0}) =>
    FileImage(File(path), scale: scale);
