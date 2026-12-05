import 'package:flutter_smart_image/flutter_smart_image.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SmartImageScope(
      config: const SmartImageConfig(
        pathAliases: {
          // Demo: logical → same folder (replace with your pack root)
          'assets/images/': 'assets/images/',
        },
        fit: BoxFit.contain,
      ),
      child: MaterialApp(
        title: 'flutter_smart_image',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SmartImage')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Network', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SmartImage.network(
            'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
            height: 120,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const _Box(
              child: Text('Network failed (offline / blocked)'),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Asset (bundled demo)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SmartImage.asset(
            'assets/demo.png',
            height: 96,
            errorBuilder: (context, error, stack) => const _Box(
              child: Text('Add example/assets/demo.png to try assets'),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Missing path → error UI', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SmartImage(
            path: 'assets/images/does_not_exist.png',
            width: 96,
            height: 96,
          ),
          const SizedBox(height: 24),
          const Text('Cached network', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SmartImage.cachedNetwork(
            'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
            height: 80,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const _Box(
              child: Text('Cached network failed'),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Inline SVG', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SmartImage.svgString(
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
            '<circle cx="12" cy="12" r="10" fill="#0F766E"/></svg>',
            width: 48,
            height: 48,
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
      alignment: Alignment.center,
      color: const Color(0xFFF3F4F6),
      child: child,
    );
  }
}
