import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/roznama_provider.dart';
import 'screens/main_screen.dart';
import 'screens/adhan_screen.dart';
import 'screens/notes_screen.dart';
import 'screens/settings_screen.dart';
import 'core/app_colors.dart';

void main() {
  runApp(const RoznamaApp());
}

class RoznamaApp extends StatelessWidget {
  const RoznamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.deepTeal500,
      brightness: Brightness.light,
    );

    return ChangeNotifierProvider(
      create: (_) => RoznamaProvider(),
      child: MaterialApp(
        title: 'روزنامة - Roznamaaa',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: scheme,
          scaffoldBackgroundColor: AppColors.scaffoldLight,
          fontFamily: null,
          cardTheme: CardThemeData(
            elevation: 0,
            color: AppColors.surfaceLight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
            ),
          ),
        ),
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const RootShell(),
      ),
    );
  }
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    MainScreen(),
    AdhanScreen(),
    NotesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle(_currentIndex)),
        centerTitle: true,
        backgroundColor: AppColors.deepTeal500,
        foregroundColor: Colors.white,
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'الروزنامة',
          ),
          NavigationDestination(
            icon: Icon(Icons.access_time_outlined),
            selectedIcon: Icon(Icons.access_time),
            label: 'الأذان',
          ),
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined),
            selectedIcon: Icon(Icons.note_alt),
            label: 'المفكرة',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'روزنامة Roznamaaa';
      case 1:
        return 'مواقيت الأذان والصلوات';
      case 2:
        return 'المفكرة والخواطر';
      case 3:
        return 'الإعدادات والتفاصيل';
      default:
        return 'روزنامة';
    }
  }
}
