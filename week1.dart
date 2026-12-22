import '../models.dart';

const ep02 = Episode("ep02", "Night 2: Matinee", "m1", {
  "m1": StoryNode(Who.narrator, "Night two. The power flickers twice before the lights decide to stay on.", next: "m2"),
  "m2": StoryNode(Who.sani, "Tonight's caller is an old friend. Do not ask him his age.", next: "m3"),
  "m3": StoryNode(Who.caller, "Good evening. Alhaji Gambo, from the old Zenith Cinema. I am looking for a film. A ship, an iceberg, two young lovers. Forgive me, my memory is a leaking roof.", next: "m4"),
  "m4": StoryNode(Who.mimi, "That is a very specific cloud of vibes. I like him already.", next: "m5"),
  "m5": StoryNode(Who.narrator, "The old man goes quiet on the line. Everyone waits for you.", choices: [
        Choice("Give him the title right away.", "m_title", effects: {Who.mimi: 1}),
        Choice("Let him find it himself, even if it takes time.", "m_wait", effects: {Who.sani: 2}, remembered: Who.sani),
      ]),
  "m_title": StoryNode(Who.zee, "It is Titanic, Alhaji. You watched it. You remember it.", next: "m6"),
  "m_wait": StoryNode(Who.zee, "Take your time, Alhaji. Dare FM has all night.", next: "m_wait2"),
  "m_wait2": StoryNode(Who.caller, "A ship... a song. She sang it in the kitchen for a week...", next: "m6"),
  "m6": StoryNode(Who.caller, "Titanic. Yes. My wife held my hand so tightly I lost the feeling in it. She said she would never let go.", next: "m7"),
  "m7": StoryNode(Who.sani, "He kept that cinema open for forty years. After she passed, he stopped coming to the shows.", next: "m8"),
  "m8": StoryNode(Who.narrator, "Sani wipes his hands on a rag. He does not need to. They are clean.", next: "m9"),
  "m9": StoryNode(Who.caller, "Thank you, child. Tell your engineer the old reel is still in the projection room.", next: "m10"),
  "m10": StoryNode(Who.narrator, "Sani looks at the transmitter and says nothing for a very long time.", next: null),
});

const ep03 = Episode("ep03", "Night 3: Hat Trick", "h1", {
  "h1": StoryNode(Who.narrator, "Night three. Chidi arrives early, wearing his lucky jersey inside out.", next: "h2"),
  "h2": StoryNode(Who.chidi, "Football night! Tonight we are winning. I can feel it in my knees.", next: "h3"),
  "h3": StoryNode(Who.mimi, "You said that about the transfer window.", next: "h4"),
  "h4": StoryNode(Who.caller, "Good evening, Dare FM. Egyptian. Left foot. Anfield. Name him, and tell Chidi that Bashir sends his greetings.", next: "h5"),
  "h5": StoryNode(Who.chidi, "Bashir? I do not know any Bashir.", next: "h6"),
  "h6": StoryNode(Who.narrator, "Chidi's voice just went up half an octave. Mimi notices. So do you.", choices: [
        Choice("Answer the question and move on.", "h_move", effects: {Who.chidi: 2}, remembered: Who.chidi),
        Choice("Ask the caller how he knows Chidi.", "h_ask", effects: {Who.chidi: -1, Who.mimi: 1}, remembered: Who.chidi),
      ]),
  "h_move": StoryNode(Who.zee, "Mohamed Salah, caller. Next question.", next: "h8"),
  "h_ask": StoryNode(Who.zee, "Greetings for Chidi? Tell us more, caller.", next: "h_ask2"),
  "h_ask2": StoryNode(Who.caller, "Chidi knows exactly what he owes.", next: "h_ask3"),
  "h_ask3": StoryNode(Who.chidi, "Cut the line. Please.", next: "h8"),
  "h8": StoryNode(Who.chidi, "Thank you. I will tell you everything. Not tonight.", next: "h9"),
  "h9": StoryNode(Who.narrator, "The line clicks off. Someone has been listening to this station for much longer than tonight.", next: null),
});

const ep04 = Episode("ep04", "Night 4: Postcard", "z1", {
  "z1": StoryNode(Who.narrator, "Night four. Country night, and the phone lines are full of people calling from far away.", next: "z2"),
  "z2": StoryNode(Who.mimi, "Line 2 is Toronto. Line 3 is Dubai. Line 4 is Chidi's cousin, ignore him.", next: "z3"),
  "z3": StoryNode(Who.caller, "Hello? My name is Halima. I called from Toronto. I got a postcard today, with a flag on it and no name.", next: "z4"),
  "z4": StoryNode(Who.caller, "My brother Yusuf left three years ago. The handwriting is his. The postmark is from Kano, from this week.", next: "z5"),
  "z5": StoryNode(Who.narrator, "Her voice is shaking. The whole studio has gone silent.", choices: [
        Choice("Promise her you will find him.", "z_promise", effects: {Who.mimi: 1, Who.sani: -1}, remembered: Who.sani),
        Choice("Tell her honestly you cannot promise, but you will try.", "z_honest", effects: {Who.sani: 2}, remembered: Who.sani),
      ]),
  "z_promise": StoryNode(Who.zee, "Halima, I will find him. You have my word, on air.", next: "z_promise2"),
  "z_promise2": StoryNode(Who.sani, "Words said on air cannot be taken back, child.", next: "z6"),
  "z_honest": StoryNode(Who.zee, "I cannot promise, Halima. But I will not stop looking.", next: "z_honest2"),
  "z_honest2": StoryNode(Who.caller, "Thank you. Everyone else just says it will be fine.", next: "z6"),
  "z6": StoryNode(Who.mimi, "The card says Nigeria in block letters. He wrote it twice, like he wanted someone to notice.", next: "z7"),
  "z7": StoryNode(Who.caller, "On the back he wrote a radio frequency. I looked it up. It is yours. It is Dare FM.", next: "z8"),
  "z8": StoryNode(Who.narrator, "Why would a missing man tell his sister to listen to this station?", next: null),
});

const ep05 = Episode("ep05", "Night 5: Wrong Number", "r1", {
  "r1": StoryNode(Who.narrator, "Night five. Rain hits the tin roof so hard the microphone picks it up.", next: "r2"),
  "r2": StoryNode(Who.sani, "Nobody touch the mixing desk with wet hands. I mean it, Chidi.", next: "r3"),
  "r3": StoryNode(Who.mimi, "Unknown number just sent me a cloud, a house and a scared face. That is not a normal text.", next: "r4"),
  "r4": StoryNode(Who.mimi, "Rain. House. Panic. Somebody's roof is giving up.", next: "r5"),
  "r5": StoryNode(Who.mimi, "That is my mother's number.", next: "r6"),
  "r6": StoryNode(Who.mimi, "She never learned to read. Emoji is how she talks to me. It is how I learned to talk back.", next: "r7"),
  "r7": StoryNode(Who.narrator, "For the first time, Mimi is not joking. Everyone looks at you.", choices: [
        Choice("Keep it quiet. Send Mimi and Chidi to her.", "r_quiet", effects: {Who.mimi: 2}, remembered: Who.mimi),
        Choice("Ask listeners on air for help.", "r_air", effects: {Who.mimi: -1, Who.chidi: 1}, remembered: Who.mimi),
      ]),
  "r_quiet": StoryNode(Who.zee, "Chidi, take the keys. Mimi, go. I have the mic.", next: "r8"),
  "r_air": StoryNode(Who.zee, "Listeners, a family near the old market needs help. Please, if you are close, go.", next: "r_air2"),
  "r_air2": StoryNode(Who.mimi, "You told the whole city my mother is in trouble.", next: "r8"),
  "r8": StoryNode(Who.narrator, "Mimi runs out into the rain. For once she does not look back to see who laughed.", next: "r9"),
  "r9": StoryNode(Who.sani, "Go with her, Chidi. The desk will survive without you.", next: "r10"),
  "r10": StoryNode(Who.narrator, "Back on the studio phone, one last message arrives from the same unknown number: an eye, and a radio.", next: null),
});

const ep06 = Episode("ep06", "Night 6: Rival Frequency", "f1", {
  "f1": StoryNode(Who.narrator, "Night six. The dial shivers, and a voice that is not yours takes over the speakers.", next: "f2"),
  "f2": StoryNode(Who.falcon, "Good evening, peasants. DJ Falcon, broadcasting live from your own transmitter.", next: "f3"),
  "f3": StoryNode(Who.sani, "Same tower. Different tenant. I told the owner this would happen.", next: "f4"),
  "f4": StoryNode(Who.falcon, "Movie night. Name this one: a beach town, a summer, and something with teeth under the water.", next: "f5"),
  "f5": StoryNode(Who.mimi, "Teeth under the water? Is he serious?", next: "f6"),
  "f6": StoryNode(Who.narrator, "Falcon is smiling. You can hear it.", choices: [
        Choice("Beat him at his own game.", "f_fight", effects: {Who.falcon: -1, Who.chidi: 1}, remembered: Who.falcon),
        Choice("Offer to share the broadcast.", "f_team", effects: {Who.falcon: 2, Who.sani: -1}, remembered: Who.falcon),
      ]),
  "f_fight": StoryNode(Who.zee, "It is Jaws, Falcon. You waste my time and my transmitter.", next: "f7"),
  "f_team": StoryNode(Who.zee, "It is Jaws. And the tower is big enough for two voices.", next: "f7"),
  "f7": StoryNode(Who.falcon, "They cut my morning slot too. Same sale. Same buyer.", next: "f8"),
  "f8": StoryNode(Who.chidi, "Buyer? What buyer?", next: "f9"),
  "f9": StoryNode(Who.falcon, "I never met them. All I have is a name they use on the phone. The Caller.", next: "f10"),
  "f10": StoryNode(Who.narrator, "On the transmitter, a red light starts to blink that has never blinked before.", next: null),
});

const ep07 = Episode("ep07", "Night 7: The Caller", "c1", {
  "c1": StoryNode(Who.narrator, "Night seven. A week on air, and the crew finally feels like a crew.", next: "c2"),
  "c2": StoryNode(Who.chidi, "Footballer night. I have waited all week for this.", next: "c3"),
  "c3": StoryNode(Who.caller, "Good evening, Dare FM. I have a word for you. A Nigerian striker, a Napoli goal machine. But first, a word for your crew.", next: "c4"),
  "c4": StoryNode(Who.caller, "Debt. Recording. And one more that I will save for later.", next: "c5"),
  "c5": StoryNode(Who.chidi, "He knows.", next: "c6"),
  "c6": StoryNode(Who.caller, "And Zee, the recorder in your bag is still running.", next: "c7"),
  "c7": StoryNode(Who.narrator, "Every face in the studio turns to you.", choices: [
        Choice("Switch it off.", "c_off", effects: {Who.chidi: 1, Who.mimi: 1}),
        Choice("Take it out and put it on the desk for everyone to see.", "c_desk", effects: {Who.sani: 2, Who.mimi: 1}, remembered: Who.sani),
        Choice("Say nothing. Keep recording.", "c_keep", effects: {Who.sani: -2, Who.chidi: -1}, remembered: Who.sani),
      ]),
  "c_off": StoryNode(Who.zee, "It is off. Whatever I recorded, I will explain.", next: "c8"),
  "c_desk": StoryNode(Who.zee, "Here. All of it. I should have told you the first night.", next: "c8"),
  "c_keep": StoryNode(Who.zee, "...", next: "c8"),
  "c8": StoryNode(Who.sani, "We will speak about this tomorrow. All of us.", next: "c9"),
  "c9": StoryNode(Who.caller, "Osimhen. The word is Osimhen. And that was only week one.", next: "c10"),
  "c10": StoryNode(Who.narrator, "The line goes dead. The red light on the transmitter stays on.", next: null),
});
