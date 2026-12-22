enum TileState { absent, present, correct }

class GuessResult {
  final String guess;
  final List<TileState> tiles;
  GuessResult(this.guess, this.tiles);
}

class GameEngine {
  static List<TileState> score(String guess, String answer) {
    guess = guess.toUpperCase();
    answer = answer.toUpperCase();
    final result = List<TileState>.filled(answer.length, TileState.absent);
    final remaining = <String, int>{};
    for (var i = 0; i < answer.length; i++) {
      if (guess[i] == answer[i]) {
        result[i] = TileState.correct;
      } else {
        remaining[answer[i]] = (remaining[answer[i]] ?? 0) + 1;
      }
    }
    for (var i = 0; i < answer.length; i++) {
      if (result[i] == TileState.correct) continue;
      final c = guess[i];
      if ((remaining[c] ?? 0) > 0) {
        result[i] = TileState.present;
        remaining[c] = remaining[c]! - 1;
      }
    }
    return result;
  }

  static String shareText({
    required int dayNumber,
    required String theme,
    required List<GuessResult> guesses,
    required bool won,
    int maxTries = 6,
    int streak = 0,
  }) {
    const map = {
      TileState.correct: '🟩',
      TileState.present: '🟨',
      TileState.absent: '⬛',
    };
    final score = won ? '${guesses.length}/$maxTries' : 'X/$maxTries';
    final grid = guesses.map((g) => g.tiles.map((t) => map[t]).join()).join('\n');
    return 'Night Shift #$dayNumber • $theme $score\n'
        '🔥 Streak: $streak\n\n$grid\n\nPlay: https://nightshift.example';
  }
}
