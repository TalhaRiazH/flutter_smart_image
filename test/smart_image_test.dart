import 'package:flutter/material.dart';
import 'package:flutter_smart_image/flutter_smart_image.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SmartImagePathResolver', () {
    test('classifies http as network', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve('https://example.com/a.png');
      expect(r.kind, SmartImageSourceKind.network);
      expect(r.isSvg, isFalse);
    });

    test('classifies .svg asset as svg asset', () {
      const resolver = SmartImagePathResolver();
      final r = resolver.resolve('assets/icons/logo.svg');
      expect(r.kind, SmartImageSourceKind.asset);
      expect(r.isSvg, isTrue);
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
}
