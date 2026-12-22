import '../models.dart';

const ep01 = Episode("ep01", "Night 1: Dead Air", "a1", {
  "a1": StoryNode(Who.narrator, "Midnight in Kano. Dare FM hums like it might die at any second.", next: "a2"),
  "a2": StoryNode(Who.zee, "Good evening, Kano. This is Dare FM. If you are awake, you are either brave or lost.", next: "a3"),
  "a3": StoryNode(Who.mimi, "Do not say \"lost.\"", next: "a4"),
  "a4": StoryNode(Who.chidi, "She said lost.", next: "a5"),
  "a5": StoryNode(Who.sani, "The transmitter says she is already lost.", next: "a6"),
  "a6": StoryNode(Who.narrator, "Line 1 lights up. Everyone looks at you.", choices: [
        Choice("Answer it, full confidence.", "b_confident", effects: {Who.mimi: 1}),
        Choice("Admit it is your first night.", "b_honest", effects: {Who.sani: 2}, remembered: Who.sani),
        Choice("Hand the call to Chidi.", "b_pass", effects: {Who.chidi: 1, Who.sani: -1}, remembered: Who.sani),
      ]),
  "b_confident": StoryNode(Who.zee, "Dare FM, you are on air. Talk to me.", next: "c1"),
  "b_honest": StoryNode(Who.zee, "Quick confession, caller: it is my first night. Be gentle.", next: "b_honest2"),
  "b_honest2": StoryNode(Who.sani, "Good. A host who admits fear lasts longer than one who hides it.", next: "c1"),
  "b_pass": StoryNode(Who.chidi, "Me? Fine. This is a penalty kick and I did not choose to take it.", next: "c1"),
  "c1": StoryNode(Who.caller, "I am looking for a word. I will tell you only that it burns, and it is not a feeling.", next: "c2"),
  "c2": StoryNode(Who.mimi, "That is literally a fire emoji. I am not even being funny.", next: "c3"),
  "c3": StoryNode(Who.narrator, "The line goes quiet. Somewhere on the dial, someone is listening to a crew who does not belong to it.", next: null),
});
