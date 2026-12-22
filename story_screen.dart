import 'package:flutter/material.dart';
import '../story/models.dart';
import '../story/story_controller.dart';
import 'palette.dart';

class StoryScreen extends StatefulWidget {
  final Episode episode;
  const StoryScreen({super.key, required this.episode});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  late final StoryController c = StoryController(widget.episode)..addListener(_changed);

  void _changed() {
    if (c.finished && mounted) {
      Navigator.of(context).pop();
      return;
    }
    if (c.toast != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text(c.toast!, style: const TextStyle(fontStyle: FontStyle.italic)),
          duration: const Duration(seconds: 2),
        ));
      c.clearToast();
      return;
    }
    setState(() {});
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final n = c.node;
    final info = characters[n.speaker]!;
    final hasChoices = n.choices.isNotEmpty;

    return Scaffold(
      backgroundColor: Palette.bg,
      appBar: AppBar(
        backgroundColor: Palette.bg,
        title: Text(widget.episode.title.toUpperCase(),
            style: const TextStyle(letterSpacing: 2, fontSize: 13, color: Palette.accent)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Skip', style: TextStyle(color: Colors.white54)),
          ),
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: c.advance,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Column(
                    key: ValueKey(n.text),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(info.portrait, style: const TextStyle(fontSize: 64)),
                      const SizedBox(height: 12),
                      if (info.name.isNotEmpty)
                        Text(info.name.toUpperCase(),
                            style: TextStyle(
                                color: info.color,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5)),
                      const SizedBox(height: 8),
                      Text(n.text,
                          style: TextStyle(
                              fontSize: 20,
                              height: 1.4,
                              color: Colors.white,
                              fontStyle: n.speaker == Who.narrator
                                  ? FontStyle.italic
                                  : FontStyle.normal)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                if (hasChoices)
                  for (final choice in n.choices)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Palette.accent),
                            padding: const EdgeInsets.all(16),
                          ),
                          onPressed: () => c.choose(choice),
                          child: Text(choice.label, textAlign: TextAlign.left),
                        ),
                      ),
                    )
                else
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text('tap to continue ▸', style: TextStyle(color: Colors.white38)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
