import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/solve.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const String _solvesKey = 'rume_solves';

  SharedPreferences? _preferences;

  Future<void> init() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  Future<List<Solve>> loadSolves() async {
    final prefs = _preferences;
    if (prefs == null) return [];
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
  }

  Future<void> saveSolves(List<Solve> solves) async {
    final prefs = _preferences;
    if (prefs == null) return;
    final payload = solves.map((solve) => jsonEncode(solve.toMap())).toList();
    await prefs.setStringList(_solvesKey, payload);
  }

  Future<void> clear() async {
    final prefs = _preferences;
    if (prefs == null) return;
    await prefs.remove(_solvesKey);
  }
}

