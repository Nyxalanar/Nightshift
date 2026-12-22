import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../engine/game_engine.dart';
import '../engine/streak_store.dart';
import '../monetization/entitlements.dart';
import 'puzzle.dart';

enum GameStatus { playing, won, lost }

class GameController extends ChangeNotifier {
  final Puzzle puzzle;
  final int day;
  static const maxTries = 6;

  final List<GuessResult> guesses = [];
  final Set<int> hinted = {};
  String current = '';
  GameStatus status = GameStatus.playing;
  String? message;
  int streak = 0;
  final Map<String, TileState> keyStates = {};

  GameController(this.puzzle, this.day);

  static Future<GameController> load(Puzzle puzzle, int day) async {
    final g = GameController(puzzle, day);
    final prefs = await SharedPreferences.getInstance();
    for (final guess in prefs.getStringList('guesses_$day') ?? []) {
      g._apply(guess);
    }
    for (final s in prefs.getStringList('hinted_$day') ?? []) {
      final i = int.parse(s);
      g.hinted.add(i);
      g.keyStates[puzzle.answer[i].toUpperCase()] = TileState.correct;
    }
    g.streak = await StreakStore.current();
    return g;
  }

  int get length => puzzle.answer.length;

  List<String> get hintLines => (hinted.toList()..sort())
      .map((i) => 'Letter ${i + 1} is ${puzzle.answer[i].toUpperCase()}')
      .toList();

  void type(String letter) {
    if (status != GameStatus.playing || current.length >= length) return;
    current += letter.toUpperCase();
    message = null;
    notifyListeners();
  }

  void backspace() {
    if (status != GameStatus.playing || current.isEmpty) return;
    current = current.substring(0, current.length - 1);
    notifyListeners();
  }

  void _apply(String guess) {
    final tiles = GameEngine.score(guess, puzzle.answer);
    guesses.add(GuessResult(guess, tiles));
    for (var i = 0; i < guess.length; i++) {
      final old = keyStates[guess[i]];
      if (old == null || tiles[i].index > old.index) keyStates[guess[i]] = tiles[i];
    }
    if (guess == puzzle.answer.toUpperCase()) {
      status = GameStatus.won;
    } else if (guesses.length >= maxTries) {
      status = GameStatus.lost;
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('guesses_$day', guesses.map((g) => g.guess).toList());
  }

  Future<void> submit() async {
    if (status != GameStatus.playing) return;
    if (current.length < length) {
      message = 'Not enough letters';
      notifyListeners();
      return;
    }
    final guess = current;
    current = '';
    _apply(guess);
    await _save();
    notifyListeners();
    if (status != GameStatus.playing) {
      streak = await StreakStore.recordResult(won: status == GameStatus.won);
      notifyListeners();
    }
  }

  /// Returns false when the player has no hints (show the paywall).
  Future<bool> useHint() async {
    if (status != GameStatus.playing) return true;
    final known = <int>{...hinted};
    for (final g in guesses) {
      for (var i = 0; i < g.tiles.length; i++) {
        if (g.tiles[i] == TileState.correct) known.add(i);
      }
    }
    final open = [for (var i = 0; i < length; i++) if (!known.contains(i)) i];
    if (open.isEmpty) return true;
    if (!await Entitlements.instance.spendHint()) return false;
    final pos = open.first;
    hinted.add(pos);
    keyStates[puzzle.answer[pos].toUpperCase()] = TileState.correct;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('hinted_$day', hinted.map((e) => '$e').toList());
    notifyListeners();
    return true;
  }

  String shareText() => GameEngine.shareText(
        dayNumber: day,
        theme: puzzle.theme,
        guesses: guesses,
        won: status == GameStatus.won,
        streak: streak,
      );
}
