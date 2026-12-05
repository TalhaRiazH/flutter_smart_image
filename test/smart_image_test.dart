import 'dart:convert';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_smart_image/flutter_smart_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SmartImagePathResolver', () {
    test('classifies http as network', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve('https://example.com/a.png');
      expect(r.kind, SmartImageSourceKind.network);
      expect(r.isSvg, isFalse);
    });

    test('classifies http as cachedNetwork when useDiskCache', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve(
        'https://example.com/a.png',
        useDiskCache: true,
      );
      expect(r.kind, SmartImageSourceKind.cachedNetwork);
    });

    test('classifies .svg asset as svg asset', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve('assets/icons/logo.svg');
      expect(r.kind, SmartImageSourceKind.asset);
      expect(r.isSvg, isTrue);
    });

    test('classifies file: URI as file', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve(
        'file:/tmp/photo.png',
        forceKind: SmartImageSourceKind.file,
      );
      expect(r.kind, SmartImageSourceKind.file);
      expect(r.isSvg, isFalse);
    });

    test('applies path aliases (longest prefix)', () {
      const resolver = SmartImagePathResolver(
        pathAliases: {
          'assets/images/': 'assets/bundled_media/',
          'assets/images/games/': 'assets/bundled_media/games/',
        },
      );
      expect(
        resolver.resolve('assets/images/games/memory.png').path,
        'assets/bundled_media/games/memory.png',
      );
      expect(
        resolver.resolve('assets/images/logo.png').path,
        'assets/bundled_media/logo.png',
      );
    });

    test('forceKind svg keeps network host', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve(
        'https://example.com/icon.svg',
        forceKind: SmartImageSourceKind.svg,
      );
      expect(r.kind, SmartImageSourceKind.network);
      expect(r.isSvg, isTrue);
    });
  });

  test('smartDecorationImage builds asset DecorationImage', () {
    final d = smartDecorationImage('assets/images/bg.png');
    expect(d.image, isA<AssetImage>());
    expect((d.image as AssetImage).assetName, 'assets/images/bg.png');
  });

  test('smartDecorationImage builds network DecorationImage', () {
    final d = smartDecorationImage('https://example.com/bg.png');
    expect(d.image, isA<NetworkImage>());
  });

  test('smartDecorationImage rejects SVG', () {
    expect(
      () => smartDecorationImage('assets/icons/a.svg'),
      throwsArgumentError,
    );
  });

  testWidgets('SmartImage.network shows placeholder then image area',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.network(
            'https://example.invalid/missing.png',
            width: 48,
            height: 48,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SmartImage), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('SmartImage.cachedNetwork uses CachedNetworkImage',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.cachedNetwork(
            'https://example.invalid/missing.png',
            width: 48,
            height: 48,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CachedNetworkImage), findsOneWidget);
  });

  testWidgets('SmartImageScope useDiskCache routes network to cached',
      (tester) async {
    await tester.pumpWidget(
      SmartImageScope(
        config: const SmartImageConfig(useDiskCache: true),
        child: const MaterialApp(
          home: Scaffold(
            body: SmartImage(
              path: 'https://example.invalid/a.png',
              width: 32,
              height: 32,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CachedNetworkImage), findsOneWidget);
  });

  testWidgets('SmartImage.svgString renders SvgPicture', (tester) async {
    const svg =
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10">'
        '<rect width="10" height="10" fill="#0F766E"/></svg>';
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.svgString(svg, width: 24, height: 24),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('SmartImage.svgMemory renders SvgPicture', (tester) async {
    final bytes = Uint8List.fromList(
      utf8.encode(
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 4 4">'
        '<circle cx="2" cy="2" r="2" fill="red"/></svg>',
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SmartImage.svgMemory(bytes, width: 16, height: 16),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('SmartImage.memory with invalid bytes shows error UI',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SmartImage.memory(
            Uint8List.fromList([1, 2, 3]),
            width: 40,
            height: 40,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SmartImage), findsOneWidget);
    expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
  });

  testWidgets('SmartImage.provider wraps Image', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SmartImage.provider(
            MemoryImage(Uint8List.fromList([1, 2, 3, 4])),
            width: 20,
            height: 20,
            errorBuilder: (context, error, stack) =>
                const Icon(Icons.error_outline),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('SmartImage.fadeIn builds FadeInImage', (tester) async {
    // 1x1 PNG
    final png = base64Decode(
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SmartImage.fadeIn(
            path: 'https://example.invalid/x.png',
            fadePlaceholder: MemoryImage(png),
            width: 32,
            height: 32,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(FadeInImage), findsOneWidget);
  });

  testWidgets('SmartImageScope merges aliases into child', (tester) async {
    late SmartImageConfig seen;
    await tester.pumpWidget(
      SmartImageScope(
        config: const SmartImageConfig(
          pathAliases: {'assets/images/': 'assets/bundled_media/'},
        ),
        child: Builder(
          builder: (context) {
            seen = SmartImageScope.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(seen.pathAliases['assets/images/'], 'assets/bundled_media/');
  });

  testWidgets('SmartImage.asset missing path shows default error UI',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.asset(
            'assets/does_not_exist.png',
            width: 40,
            height: 40,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SmartImage), findsOneWidget);
    expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
  });

  testWidgets('SmartImage.svg asset path builds SvgPicture', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.svg(
            'assets/icons/missing.svg',
            width: 24,
            height: 24,
            errorBuilder: _iconError,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('SmartImage auto-detects .svg path as SvgPicture', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage(
            path: 'assets/icons/auto.svg',
            width: 20,
            height: 20,
            errorBuilder: _iconError,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('SmartImage.file builds filesystem image widget', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.file(
            '/tmp/flutter_smart_image_missing.png',
            width: 32,
            height: 32,
            errorBuilder: _iconError,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SmartImage), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('SmartImage.file .svg uses SvgPicture', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SmartImage.file(
            '/tmp/flutter_smart_image_missing.svg',
            width: 24,
            height: 24,
            errorBuilder: _iconError,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('SmartImage.path with aliases remaps before asset load',
      (tester) async {
    await tester.pumpWidget(
      SmartImageScope(
        config: const SmartImageConfig(
          pathAliases: {'assets/images/': 'assets/bundled_media/'},
        ),
        child: const MaterialApp(
          home: Scaffold(
            body: SmartImage(
              path: 'assets/images/logo.png',
              width: 24,
              height: 24,
              errorBuilder: _iconError,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);
  });

  test('SmartImageConfig.merge overlays aliases and defaults', () {
    const base = SmartImageConfig(
      pathAliases: {'a/': 'b/'},
      useDiskCache: false,
      fit: BoxFit.contain,
    );
    final merged = base.merge(
      const SmartImageConfig(
        pathAliases: {'c/': 'd/'},
        useDiskCache: true,
        fit: BoxFit.cover,
      ),
    );
    expect(merged.pathAliases, {'a/': 'b/', 'c/': 'd/'});
    expect(merged.useDiskCache, isTrue);
    expect(merged.fit, BoxFit.cover);
  });

  test('smartDecorationImage applies aliases', () {
    final d = smartDecorationImage(
      'assets/images/bg.png',
      pathAliases: {'assets/images/': 'assets/bundled_media/'},
    );
    expect(d.image, isA<AssetImage>());
    expect((d.image as AssetImage).assetName, 'assets/bundled_media/bg.png');
  });
}

Widget _iconError(BuildContext context, Object error, StackTrace? stack) {
  return const Icon(Icons.error_outline);
}
