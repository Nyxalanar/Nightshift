import 'package:shared_preferences/shared_preferences.dart';

class StreakStore {
  static String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Future<int> recordResult({required bool won, DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final today = now ?? DateTime.now();
    final last = prefs.getString('lastPlayed');
    var streak = prefs.getInt('streak') ?? 0;
    if (last == _key(today)) return streak;
    final yesterday = _key(today.subtract(const Duration(days: 1)));
    if (won) {
      streak = (last == yesterday) ? streak + 1 : 1;
    } else {
      streak = 0;
    }
    final best = prefs.getInt('best') ?? 0;
    if (streak > best) await prefs.setInt('best', streak);
    await prefs.setInt('streak', streak);
    await prefs.setString('lastPlayed', _key(today));
    return streak;
  }

  static Future<int> current() async =>
      (await SharedPreferences.getInstance()).getInt('streak') ?? 0;
}
