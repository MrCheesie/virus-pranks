import { $ } from "bun"; // run terminal commands with bun
import { sleep } from "bun";

// pause time
const PAUSE_TIME: number = 10;
// phrases
const phrases: Array<string> = [
  "This device is possesed",
  "Press control plus C to perform exorcism",
  "Insert evil laugh",
  "I'm still less evil than Chrome, it collects all your data.",
  "Hey, I am Siri",
  "I DEEM YOU UNWORTHY",
  "Press option plus tab 1000 times to open calculator",
  "You should worry. this is a virus",
  "Never visit sketchy websites",
  "Insert spooooooooooky noises",
  "What's for lunch? I prefer sticks of DDR5",
  "Don't tell my owner but I'm writing a ransomware",
  "Hey there! Do you mind getting out?",
  "I'm Batman.",
  "Let me tell you a joke. What does a snowman use to search things up? The winter-net! Insert laugh track Hahahaha",
  "DO NOT TOUCH THE SCREEN, WHATEVER YOU DO.",
  "I am clippy... 's evil brother",
  "Spoiler alert: Dobby the elf dies in book 7",
  "Spoiler alert: Darth Vader is Luke's father.",
  "Eat Cheese and be happy.. smiley face",
  "Windows 16 is coming, you'll regret not buying a Mac now",
  "I use Vim. If you don't know what that is, get out.",
  "Open source software rocks",
  "This is why you should never download local AI models... Just kidding.. Unless?",
  "Bugs are just features you haven't planned for",
  "Insert more spoooooooooooky noises",
  "I am Zarvox, destroyer of Windows",
  "Press command plus Q to stop me",
  "What do you call a robot that runs into walls?.. WALL - E",
  "I am hungry, feed me code!",
];

// get and return a random phrase. Reroll every single call
function get_random_phrase(): string {
  let random_phrase: string = phrases[Math.floor(Math.random() * phrases.length)];
  return random_phrase;
}

async function speak(phrase: string) {
  await $`say -v Zarvox "${phrase}"`;
  console.log(phrase);
}

// init virus
await speak("virus initialised");
await sleep(2000); // wait 2s

// main loop
while (true) {
  await speak(get_random_phrase());
  await sleep(PAUSE_TIME); // wait 10s
}
