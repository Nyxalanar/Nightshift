import 'package:flutter/material.dart';
import '../engine/game_engine.dart';

class Palette {
  static const bg = Color(0xFF0E1116);
  static const tileEmpty = Color(0xFF1C222B);
  static const tileBorder = Color(0xFF3A4350);
  static const accent = Color(0xFFFFB020);
  static const correct = Color(0xFF2EBD6B);
  static const present = Color(0xFFE0A91F);
  static const absent = Color(0xFF444C58);

  static Color forState(TileState? s) => switch (s) {
        TileState.correct => correct,
        TileState.present => present,
        TileState.absent => absent,
        null => tileEmpty,
      };
}
