import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../game/game_controller.dart';
import '../monetization/ad_service.dart';
import '../story/schedule.dart';
import 'board.dart';
import 'keyboard.dart';
import 'palette.dart';
import 'paywall_screen.dart';
import 'story_screen.dart';

class GameScreen extends StatefulWidget {
  final GameController game;
  const GameScreen({super.key, required this.game});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  GameController get g => widget.game;
  bool _sheetShown = false;

  @override
  void initState() {
    super.initState();
    g.addListener(_onChange);
    if (g.status != GameStatus.playing) {
      _sheetShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _showResult());
    }
  }

  @override
  void dispose() {
    g.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    setState(() {});
    if (g.status != GameStatus.playing && !_sheetShown) {
      _sheetShown = true;
      Future.delayed(const Duration(milliseconds: 1900), _showResult);
    }
  }

  void _showResult() {
    if (!mounted) return;
    final won = g.status == GameStatus.won;
    showModalBottomSheet(
      context: context,
      backgroundColor: Palette.tileEmpty,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(won ? 'Caller connected! 📞' : 'Dead air… 📻',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 8),
          Text('The word was ${g.puzzle.answer.toUpperCase()}',
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text('🔥 Streak: ${g.streak}',
              style: const TextStyle(color: Palette.accent, fontSize: 18)),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: Palette.accent, foregroundColor: Colors.black),
            onPressed: () => SharePlus.instance.share(ShareParams(text: g.shareText())),
            icon: const Icon(Icons.share),
            label: const Text('Share result'),
          ),
          const SizedBox(height: 8),
          if (episodeForDay(g.day) != null)
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => StoryScreen(episode: episodeForDay(g.day)!)));
                AdService.instance.showIfAllowed();
              },
              child: const Text('Continue the story ▸',
                  style: TextStyle(color: Palette.accent)),
            ),
        ]),
      ),
    );
  }

  void _openPaywall() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PaywallScreen()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.bg,
      appBar: AppBar(
        backgroundColor: Palette.bg,
        title: Text('NIGHT SHIFT • ${g.puzzle.theme.toUpperCase()}',
            style: const TextStyle(letterSpacing: 2, fontSize: 14, color: Palette.accent)),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Hint',
            icon: const Icon(Icons.lightbulb_outline, color: Palette.accent),
            onPressed: () async {
              final ok = await g.useHint();
              if (!ok && mounted) _openPaywall();
            },
          ),
          IconButton(
            tooltip: 'Night Shift Pass',
            icon: const Icon(Icons.star_border, color: Palette.accent),
            onPressed: _openPaywall,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(g.puzzle.clue,
                  textAlign: TextAlign.center, style: const TextStyle(fontSize: 40)),
            ),
            for (final line in g.hintLines)
              Text('💡 $line', style: const TextStyle(color: Palette.accent)),
            SizedBox(
              height: 22,
              child: Text(g.message ?? '', style: const TextStyle(color: Colors.redAccent)),
            ),
            Expanded(child: Center(child: FittedBox(child: Board(game: g)))),
            GameKeyboard(game: g),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
