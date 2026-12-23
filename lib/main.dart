import 'package:flutter/material.dart';

void main() {
  runApp(const BlueprintStarterApp());
}

class BlueprintStarterApp extends StatelessWidget {
  const BlueprintStarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1D873B),
      brightness: Brightness.light,
    );
    return MaterialApp(
      title: 'roznamaaa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF6F8F6),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.55)),
          ),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: BlueprintHomePage(),
      ),
    );
  }
}

class BlueprintHomePage extends StatelessWidget {
  const BlueprintHomePage({super.key});

  static const List<String> _activities = [
    'MainActivity',
    'AdhanActivity'
  ];

  static const List<String> _colors = [
    'background_dark: #ff444444',
    'background_light: #ffffffff',
    'call_notification_answer_color: #ff1d873b',
    'call_notification_decline_color: #ffd93025',
    'error_color_material_light: #ffff5722',
    'material_deep_teal_500: #ff008577',
    'primary_text_default_material_light: #de000000',
    'switch_thumb_disabled_material_light: #ffbdbdbd',
    'switch_thumb_normal_material_light: #fff1f1f1',
    'tooltip_background_dark: #e6616161'
  ];

  static const List<String> _assets = [
    'ALMONIEE.otf',
    'Arial-Bold.ttf',
    'Arial.ttf',
    'BubblegumSans-Regular.ttf',
    'Cairo-Black.ttf',
    'Cairo-Bold.ttf',
    'Cairo-ExtraBold.ttf',
    'Cairo-ExtraLight.ttf',
    'Cairo-Light.ttf',
    'Cairo-Medium.ttf',
    'Cairo-Regular.ttf',
    'DigitalNumbers.ttf',
    'MaterialIcons-Regular.otf',
    'Roboto-Black.ttf',
    'Roboto-Bold.ttf'
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('roznamaaa'),
        centerTitle: true,
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'مشروع ابتدائي جاهز للتطوير في المصنع',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text('الحزمة المرجعية: com.roznamaaa'),
                  const SizedBox(height: 6),
                  Text(
                    'استخدم زر «تعديل المشروع» داخل المصنع لبناء الشاشات الفعلية شاشةً شاشةً اعتماداً على البيانات المستخرجة في REPORT.md وPROMPT.txt.',
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_activities.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الشاشات الحقيقية المرصودة (${_activities.length})',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final a in _activities)
                          Chip(label: Text(a, style: const TextStyle(fontSize: 12))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          if (_colors.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('الألوان المرجعية المستخرجة',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    for (final c in _colors)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text('• $c', style: const TextStyle(fontSize: 12)),
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (_assets.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('أبرز ملفات الأصول والخطوط',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    for (final a in _assets)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text('• $a', style: const TextStyle(fontSize: 12)),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
