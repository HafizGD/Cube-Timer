import 'package:flutter/material.dart';

import 'models/solve.dart';
import 'screens/history_screen.dart';
import 'screens/timer_screen.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.instance.init();
  runApp(const CubeTimerApp());
}

class CubeTimerApp extends StatefulWidget {
  const CubeTimerApp({super.key});

  @override
  State<CubeTimerApp> createState() => _CubeTimerAppState();
}

class _CubeTimerAppState extends State<CubeTimerApp> {
  int _selectedIndex = 0;
  List<Solve> _solves = [];
  bool _isLoading = true;

  static final ThemeData _appTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.tealAccent,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF101010),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Color(0xFF222222),
      contentTextStyle: TextStyle(color: Colors.white),
    ),
  );

  @override
  void initState() {
    super.initState();
    _loadSolves();
  }

  Future<void> _loadSolves() async {
    final loaded = await StorageService.instance.loadSolves();
    if (!mounted) return;
    setState(() {
      _solves = loaded;
      _isLoading = false;
    });
  }

  Future<void> _persistSolves() async {
    await StorageService.instance.saveSolves(_solves);
  }

  Future<void> _handleSolveRecorded(Solve solve) async {
    setState(() {
      _solves = [solve, ..._solves];
    });
    await _persistSolves();
  }

  Future<void> _handleDeleteSolve(int index) async {
    if (index < 0 || index >= _solves.length) return;
    setState(() {
      _solves.removeAt(index);
    });
    await _persistSolves();
  }

  Future<void> _handleClearHistory() async {
    setState(() {
      _solves = [];
    });
    await StorageService.instance.clear();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      TimerScreen(
        solves: List.unmodifiable(_solves),
        onSolveRecorded: _handleSolveRecorded,
      ),
      HistoryScreen(
        solves: List.unmodifiable(_solves),
        onDeleteSolve: _handleDeleteSolve,
        onClearAll: _handleClearHistory,
      ),
    ];

    return MaterialApp(
      title: 'RuMe Cube Timer',
      debugShowCheckedModeBanner: false,
      theme: _appTheme,
      home: Scaffold(
        body: _isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.tealAccent),
              )
            : IndexedStack(
                index: _selectedIndex,
                children: pages,
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          backgroundColor: const Color(0xFF151515),
          indicatorColor: Colors.tealAccent.withValues(alpha: 0.2),
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.timer_outlined),
              selectedIcon: Icon(Icons.timer, color: Colors.tealAccent),
              label: 'Timer',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history, color: Colors.tealAccent),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
