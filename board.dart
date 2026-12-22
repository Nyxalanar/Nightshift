import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../engine/game_engine.dart';
import '../game/game_controller.dart';
import 'palette.dart';

class FlipTile extends StatefulWidget {
  final String letter;
  final TileState? state;
  final int index;
  const FlipTile({super.key, required this.letter, required this.state, required this.index});

  @override
  State<FlipTile> createState() => _FlipTileState();
}

class _FlipTileState extends State<FlipTile> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 500));

  @override
  void initState() {
    super.initState();
    if (widget.state != null) _c.value = 1;
  }

  @override
  void didUpdateWidget(FlipTile old) {
    super.didUpdateWidget(old);
    if (old.state == null && widget.state != null) {
      Future.delayed(Duration(milliseconds: widget.index * 300), () {
        if (mounted) _c.forward(from: 0);
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = _c.value;
        final showFront = t < 0.5;
        final angle = showFront ? t * math.pi : (1 - t) * math.pi;
        final revealed = !showFront || (widget.state != null && t >= 1);
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.002)
            ..rotateX(angle),
          child: Container(
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: revealed ? Palette.forState(widget.state) : Palette.tileEmpty,
              border: Border.all(
                color: widget.letter.isEmpty ? Palette.tileBorder : Palette.accent.withAlpha(153),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Text(widget.letter,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
        );
      },
    );
  }
}

class Board extends StatelessWidget {
  final GameController game;
  const Board({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(GameController.maxTries, (row) {
        final submitted = row < game.guesses.length ? game.guesses[row] : null;
        final isCurrent = row == game.guesses.length;
        return SizedBox(
          height: 56,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(game.length, (col) {
              String letter = '';
              TileState? state;
              if (submitted != null) {
                letter = submitted.guess[col];
                state = submitted.tiles[col];
              } else if (isCurrent && col < game.current.length) {
                letter = game.current[col];
              }
              return SizedBox(width: 56, child: FlipTile(letter: letter, state: state, index: col));
            }),
          ),
        );
      }),
    );
  }
}
