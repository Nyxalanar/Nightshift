import 'package:flutter/material.dart';
import '../game/game_controller.dart';
import 'palette.dart';

class GameKeyboard extends StatelessWidget {
  final GameController game;
  const GameKeyboard({super.key, required this.game});

  static const rows = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var r = 0; r < rows.length; r++)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (r == 2) _key(context, 'ENTER', wide: true, onTap: game.submit),
              for (final ch in rows[r].split(''))
                _key(context, ch,
                    color: game.keyStates.containsKey(ch)
                        ? Palette.forState(game.keyStates[ch])
                        : Palette.tileBorder,
                    onTap: () => game.type(ch)),
              if (r == 2) _key(context, '⌫', wide: true, onTap: game.backspace),
            ],
          ),
      ],
    );
  }

  Widget _key(BuildContext context, String label,
      {Color color = Palette.tileBorder, bool wide = false, required VoidCallback onTap}) {
    final w = (MediaQuery.of(context).size.width - 24) / 10;
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: SizedBox(
            width: wide ? w * 1.5 : w,
            height: 52,
            child: Center(
              child: Text(label,
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold, fontSize: wide ? 12 : 16)),
            ),
          ),
        ),
      ),
    );
  }
}
