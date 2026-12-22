import 'package:flutter/material.dart';

enum Who { narrator, zee, sani, chidi, mimi, falcon, caller }

class CharacterInfo {
  final String name;
  final String portrait;
  final Color color;
  const CharacterInfo(this.name, this.portrait, this.color);
}

const characters = <Who, CharacterInfo>{
  Who.narrator: CharacterInfo('', '📻', Color(0xFF8A94A3)),
  Who.zee: CharacterInfo('Zee', '🎙️', Color(0xFFFFB020)),
  Who.sani: CharacterInfo('Mallam Sani', '🧰', Color(0xFF4FA3E0)),
  Who.chidi: CharacterInfo('Chidi', '⚽', Color(0xFF2EBD6B)),
  Who.mimi: CharacterInfo('Mimi', '📱', Color(0xFFE05CC0)),
  Who.falcon: CharacterInfo('DJ Falcon', '🦅', Color(0xFFE0584F)),
  Who.caller: CharacterInfo('Caller', '☎️', Color(0xFFB08CFF)),
};

class Choice {
  final String label;
  final String next;
  final Map<Who, int> effects;
  final Who? remembered;
  const Choice(this.label, this.next, {this.effects = const {}, this.remembered});
}

class StoryNode {
  final Who speaker;
  final String text;
  final String? next;
  final List<Choice> choices;
  final String? gate;
  final Map<String, String> gateNext;
  const StoryNode(this.speaker, this.text,
      {this.next, this.choices = const [], this.gate, this.gateNext = const {}});
}

class Episode {
  final String id;
  final String title;
  final String start;
  final Map<String, StoryNode> nodes;
  const Episode(this.id, this.title, this.start, this.nodes);
}
