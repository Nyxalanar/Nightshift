import '../models.dart';

const ep14 = Episode("ep14", "Night 14: Empty Chair", "e1", {
  "e1": StoryNode(Who.narrator, "Night fourteen. Two weeks on air. The studio is quiet in a way it has never been.", next: "e2"),
  "e2": StoryNode(Who.narrator, "", gate: "leaver", gateNext: {"chidi": "ch1", "mimi": "mi1", "sani": "sa1"}),
  "ch1": StoryNode(Who.chidi, "I took a job in Lagos. A real salary. I cannot pay Bashir back on a station that might not exist next month.", next: "ch2"),
  "ch2": StoryNode(Who.narrator, "He is not looking at you.", choices: [
        Choice("Ask him to stay.", "ch_ask"),
        Choice("Wish him luck, and mean it.", "ch_bless", effects: {Who.chidi: 2}),
      ]),
  "ch_ask": StoryNode(Who.zee, "Stay. We will find the money together.", next: "ch_ask2"),
  "ch_ask2": StoryNode(Who.chidi, "I wish it were that simple.", next: "ch3"),
  "ch_bless": StoryNode(Who.zee, "Go. And come back with a better jersey.", next: "ch_bless2"),
  "ch_bless2": StoryNode(Who.chidi, "Inside out is a style choice.", next: "ch3"),
  "ch3": StoryNode(Who.narrator, "His jersey stays on the back of the chair. Nobody touches it.", next: "e9"),
  "mi1": StoryNode(Who.mimi, "A company in Abuja offered me a real job. Remote, but I have to move. My mother's roof will not fix itself.", next: "mi2"),
  "mi2": StoryNode(Who.narrator, "She is smiling. It does not reach her eyes.", choices: [
        Choice("Ask her to stay.", "mi_ask"),
        Choice("Tell her she deserves it.", "mi_bless", effects: {Who.mimi: 2}),
      ]),
  "mi_ask": StoryNode(Who.zee, "Stay. You are the best thing about this place.", next: "mi_ask2"),
  "mi_ask2": StoryNode(Who.mimi, "That is exactly why it hurts to go.", next: "mi3"),
  "mi_bless": StoryNode(Who.zee, "You deserve more than this tin roof, Mimi. Go.", next: "mi3"),
  "mi3": StoryNode(Who.narrator, "Her last message on the studio phone is a single emoji: a radio. No words needed.", next: "e9"),
  "sa1": StoryNode(Who.sani, "The tower will hold for a while. I will not be here to fix it. There is something I should have done three years ago.", next: "sa2"),
  "sa2": StoryNode(Who.narrator, "Three years. You file that away.", choices: [
        Choice("Ask him to stay.", "sa_ask"),
        Choice("Let him go with your blessing.", "sa_bless", effects: {Who.sani: 2}),
      ]),
  "sa_ask": StoryNode(Who.zee, "We need you here, Mallam. The tower needs you.", next: "sa_ask2"),
  "sa_ask2": StoryNode(Who.sani, "The tower needs a man who is not afraid of his own history.", next: "sa3"),
  "sa_bless": StoryNode(Who.zee, "Whatever it is, Mallam, go and do it. We will keep the light on.", next: "sa3"),
  "sa3": StoryNode(Who.narrator, "He leaves his tools on the bench, in order. Someone will have to learn what each one is for.", next: "e9"),
  "e9": StoryNode(Who.narrator, "An empty chair at the desk. The light on the transmitter blinks, steady, like a heartbeat.", next: "e10"),
  "e10": StoryNode(Who.zee, "Good evening, Kano. This is Dare FM, and tonight we are one voice short.", next: null),
});
