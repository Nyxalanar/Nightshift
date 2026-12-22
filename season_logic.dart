import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';
import 'story_store.dart';

class SeasonLogic {
  static Future<String> resolve(String gate) async {
    final rel = await StoryStore.relationships();
    final prefs = await SharedPreferences.getInstance();

    switch (gate) {
      case 'leaver':
        final saved = prefs.getString('leaver');
        if (saved != null) return saved;
        final scores = {
          'chidi': rel[Who.chidi] ?? 0,
          'mimi': rel[Who.mimi] ?? 0,
          'sani': rel[Who.sani] ?? 0,
        };
        var worst = 'chidi';
        for (final e in scores.entries) {
          if (e.value < scores[worst]!) worst = e.key;
        }
        await prefs.setString('leaver', worst);
        return worst;

      case 'bond':
        final total = (rel[Who.chidi] ?? 0) + (rel[Who.mimi] ?? 0) + (rel[Who.sani] ?? 0);
        return total >= 6 ? 'strong' : 'weak';
    }
    return 'default';
  }
}
