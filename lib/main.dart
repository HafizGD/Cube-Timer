import 'package:flutter/material.dart';

import 'models/solve.dart';
import 'screens/history_screen.dart';
import 'screens/timer_screen.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.instance.init();
  runApp(const RuMeApp());
}

class RuMeApp extends StatefulWidget {
  const RuMeApp({super.key});

  @override
  State<RuMeApp> createState() => _RuMeAppState();
}

class _RuMeAppState extends State<RuMeApp> {
  int _selectedIndex = 0;
  List<Solve> _solv  es = [];
  bool _isLoading = true;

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

    final theme = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.tealAccent,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: Colors.black,
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Colors.white10,
        contentTextStyle: TextStyle(color: Colors.white),
      ),
    );

    return MaterialApp(
      title: 'RuMe',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Scaffold(
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : IndexedStack(
                index: _selectedIndex,
                children: pages,
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.timer_outlined),
              selectedIcon: Icon(Icons.timer),
              label: 'Timer',
            ),
            NavigationDestination(
              icon: Icon(Icons.list_alt_outlined),
              selectedIcon: Icon(Icons.list_alt),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}
