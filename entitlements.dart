import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Entitlements extends ChangeNotifier {
  static final instance = Entitlements._();
  Entitlements._();

  DateTime? _premiumUntil;
  int hints = 0;

  bool get isPremium => _premiumUntil != null && DateTime.now().isBefore(_premiumUntil!);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final ms = p.getInt('premium_until');
    _premiumUntil = ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
    hints = p.getInt('hints') ?? 0;
    notifyListeners();
  }

  Future<void> grantPremium() async {
    _premiumUntil = DateTime.now().add(const Duration(days: 35));
    final p = await SharedPreferences.getInstance();
    await p.setInt('premium_until', _premiumUntil!.millisecondsSinceEpoch);
    notifyListeners();
  }

  Future<void> addHints(int n) async {
    hints += n;
    final p = await SharedPreferences.getInstance();
    await p.setInt('hints', hints);
    notifyListeners();
  }

  Future<bool> spendHint() async {
    final p = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    if (isPremium && p.getString('free_hint_day') != today) {
      await p.setString('free_hint_day', today);
      return true;
    }
    if (hints > 0) {
      hints--;
      await p.setInt('hints', hints);
      notifyListeners();
      return true;
    }
    return false;
  }
}
