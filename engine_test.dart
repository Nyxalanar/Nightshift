import 'package:flutter_test/flutter_test.dart';
import 'package:night_shift/engine/game_engine.dart';

void main() {
  test('duplicate letters scored correctly', () {
    final r = GameEngine.score('SPEED', 'ABIDE');
    expect(r, [
      TileState.absent, TileState.absent, TileState.present,
      TileState.absent, TileState.present,
    ]);
  });
  test('exact match', () {
    expect(GameEngine.score('BRAIN', 'BRAIN').every((t) => t == TileState.correct), true);
  });
}
