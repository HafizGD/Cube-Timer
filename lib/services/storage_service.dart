import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/solve.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const String _solvesKey = 'rume_solves';

  SharedPreferences? _preferences;

  Future<SharedPreferences> _getPrefs() async {
    _preferences ??= await SharedPreferences.getInstance();
    return _preferences!;
  }

  Future<void> init() async {
    await _getPrefs();
  }

  Future<List<Solve>> loadSolves() async {
    try {
      final prefs = await _getPrefs();
      final rawList = prefs.getStringList(_solvesKey) ?? [];
      return rawList
          .map((raw) {
            try {
              final decoded = jsonDecode(raw) as Map<String, dynamic>;
              return Solve.fromMap(decoded);
            } catch (_) {
              return null;
            }
          })
          .whereType<Solve>()
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveSolves(List<Solve> solves) async {
    try {
      final prefs = await _getPrefs();
      final payload = solves.map((solve) => jsonEncode(solve.toMap())).toList();
      await prefs.setStringList(_solvesKey, payload);
    } catch (_) {
      // Ignore or log error
    }
  }

  Future<void> clear() async {
    try {
      final prefs = await _getPrefs();
      await prefs.remove(_solvesKey);
    } catch (_) {
      // Ignore or log error
    }
  }
}
