import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

class StoryStore {
  static Future<Map<Who, int>> relationships() async {
    final p = await SharedPreferences.getInstance();
    return {
      for (final w in [Who.sani, Who.chidi, Who.mimi, Who.falcon])
        w: p.getInt('rel_${w.name}') ?? 0
    };
  }

  static Future<void> applyEffects(Map<Who, int> effects) async {
    final p = await SharedPreferences.getInstance();
    for (final e in effects.entries) {
      final k = 'rel_${e.key.name}';
      await p.setInt(k, (p.getInt(k) ?? 0) + e.value);
    }
  }

  static Future<void> saveChoice(String episodeId, String choiceLabel) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('choice_$episodeId', choiceLabel);
  }

  static Future<bool> isCompleted(String episodeId) async =>
      (await SharedPreferences.getInstance()).getBool('done_$episodeId') ?? false;

  static Future<void> markCompleted(String episodeId) async =>
      (await SharedPreferences.getInstance()).setBool('done_$episodeId', true);
}
