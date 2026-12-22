import 'dart:convert';
import 'package:flutter/services.dart';
import '../engine/daily.dart';
import 'puzzle.dart';

class PuzzleRepository {
  final Map<String, List<Puzzle>> _byTheme;
  PuzzleRepository._(this._byTheme);

  static Future<PuzzleRepository> load() async {
    final raw = jsonDecode(await rootBundle.loadString('assets/puzzles.json'))
        as Map<String, dynamic>;
    final map = <String, List<Puzzle>>{};
    for (final e in raw.entries) {
      map[e.key] = [
        for (final p in e.value as List)
          Puzzle(e.key, p['clue'] as String, (p['answer'] as String).toUpperCase())
      ];
    }
    return PuzzleRepository._(map);
  }

  Puzzle forDay(int day) {
    final list = _byTheme[themeForDay(day)]!;
    return list[indexForDay(day, list.length)];
  }
}
