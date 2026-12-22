import '../models.dart';

const ep30 = Episode("ep30", "Night 30: Last Call", "x1", {
  "x1": StoryNode(Who.narrator, "Night thirty. Midnight. The red light on the transmitter is steady, and the studio door opens.", next: "x2"),
  "x2": StoryNode(Who.caller, "My name is Yusuf. Some of you have already met my handwriting.", next: "x3"),
  "x3": StoryNode(Who.caller, "Three years ago I broke this station. Since then I have bought its debt. Tonight I can sell it to the developers, or give it back. I needed to know if this crew was worth giving it to.", next: "x4"),
  "x4": StoryNode(Who.narrator, "Every voice in the studio waits for yours.", choices: [
        Choice("Fight for the tower. Raise the money together, on air.", "save_1"),
        Choice("Take the offer. Let the station go, and keep each other.", "sell_1"),
        Choice("Leave the tower behind. Take Dare FM online.", "sig_1"),
      ]),
  "save_1": StoryNode(Who.zee, "Listeners of Kano, this is Dare FM, and we are asking for your help.", next: "save_g"),
  "save_g": StoryNode(Who.narrator, "", gate: "bond", gateNext: {"strong": "save_s", "weak": "save_w"}),
  "save_s": StoryNode(Who.narrator, "The phone lines never stop. Neighbours, taxi drivers, students in other cities. By dawn the debt is gone, and the whole crew is still in the room.", next: "end"),
  "save_w": StoryNode(Who.narrator, "The calls come in slowly. By dawn you are short, but Yusuf quietly covers the rest. The station lives, but the crew is not quite the same.", next: "end"),
  "sell_1": StoryNode(Who.zee, "We will take the offer. A station is a building. A crew is something else.", next: "sell_g"),
  "sell_g": StoryNode(Who.narrator, "", gate: "bond", gateNext: {"strong": "sell_s", "weak": "sell_w"}),
  "sell_s": StoryNode(Who.narrator, "The tower comes down in spring. The crew starts a new show in a rented garage, and nobody ever misses a night.", next: "end"),
  "sell_w": StoryNode(Who.narrator, "The tower comes down in spring. You all swear you will stay in touch. The messages get shorter every month.", next: "end"),
  "sig_1": StoryNode(Who.zee, "Dare FM does not need a tower. It needs a signal, and a reason to switch on.", next: "sig_g"),
  "sig_g": StoryNode(Who.narrator, "", gate: "bond", gateNext: {"strong": "sig_s", "weak": "sig_w"}),
  "sig_s": StoryNode(Who.narrator, "The first online broadcast has forty listeners. The second has four thousand. Falcon sends a message from the booth next door: he wants in.", next: "end"),
  "sig_w": StoryNode(Who.narrator, "The first online broadcast has forty listeners, and half the crew is missing. You keep the signal alive, one night at a time.", next: "end"),
  "end": StoryNode(Who.narrator, "Dare FM, signing off. See you at midnight.", next: null),
});
