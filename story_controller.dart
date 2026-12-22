import 'package:flutter/foundation.dart';
import 'models.dart';
import 'season_logic.dart';
import 'story_store.dart';

class StoryController extends ChangeNotifier {
  final Episode episode;
  late StoryNode node;
  String? toast;
  bool finished = false;

  StoryController(this.episode) {
    node = episode.nodes[episode.start]!;
  }

  void advance() {
    if (node.choices.isNotEmpty) return;
    _go(node.next);
  }

  Future<void> choose(Choice c) async {
    await StoryStore.applyEffects(c.effects);
    await StoryStore.saveChoice(episode.id, c.label);
    if (c.remembered != null) {
      toast = '${characters[c.remembered]!.name} will remember that.';
    }
    await _go(c.next);
  }

  Future<void> _go(String? id) async {
    if (id == null) {
      finished = true;
      StoryStore.markCompleted(episode.id);
    } else {
      node = episode.nodes[id]!;
      while (node.gate != null) {
        final key = await SeasonLogic.resolve(node.gate!);
        final target = node.gateNext[key] ?? node.gateNext['default']!;
        node = episode.nodes[target]!;
      }
    }
    notifyListeners();
  }

  void clearToast() {
    toast = null;
    notifyListeners();
  }
}
