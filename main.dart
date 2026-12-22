import 'package:flutter/material.dart';
import 'engine/daily.dart';
import 'game/game_controller.dart';
import 'game/puzzle_repository.dart';
import 'monetization/ad_service.dart';
import 'monetization/entitlements.dart';
import 'monetization/purchase_service.dart';
import 'ui/game_screen.dart';
import 'ui/palette.dart';

void main() => runApp(const NightShiftApp());

class NightShiftApp extends StatelessWidget {
  const NightShiftApp({super.key});

  Future<GameController> _boot() async {
    await Entitlements.instance.load();
    AdService.instance.init();
    PurchaseService.instance.init();
    final repo = await PuzzleRepository.load();
    final day = dayNumber(DateTime.now());
    return GameController.load(repo.forDay(day), day);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: FutureBuilder<GameController>(
        future: _boot(),
        builder: (_, snap) {
          if (snap.hasData) return GameScreen(game: snap.data!);
          return const Scaffold(
            backgroundColor: Palette.bg,
            body: Center(child: Text('📻', style: TextStyle(fontSize: 64))),
          );
        },
      ),
    );
  }
}
