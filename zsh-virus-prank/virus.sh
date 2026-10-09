#!/usr/bin/env zsh

pause_time=10
phrases=(
    "This device is possesed"
    "Press control plus C to perform exorcism"
    "Insert evil laugh"
    "I'm still less evil than Chrome  it collects all your data."
    "Hey  I am Siri"
    "I DEEM YOU UNWORTHY"
    "Press option plus tab 1000 times to open calculator"
    "You should worry. this is a virus"
    "Never visit sketchy websites"
    "Insert spooooooooooky noises"
    "What's for lunch? I prefer sticks of DDR5"
    "Don't tell my owner but I'm writing a ransomware"
    "Hey there! Do you mind getting out?"
    "I'm Batman."
    "Let me tell you a joke. What does a snowman use to search things up? The winter-net! Insert laugh track Hahahaha"
    "DO NOT TOUCH THE SCREEN  WHATEVER YOU DO."
    "I am clippy... 's evil brother"
    "Spoiler alert: Dobby the elf dies in book 7"
    "Spoiler alert: Darth Vader is Luke's father."
    "Eat Cheese and be happy.. smiley face"
    "Windows 16 is coming  you'll regret not buying a Mac now"
    "I use Vim. If you don't know what that is  get out."
    "Open source software rocks"
    "This is why you should never download local AI models... Just kidding.. Unless?"
    "Bugs are just features you haven't planned for"
    "Insert more spoooooooooooky noises"
    "I am Zarvox  destroyer of Windows"
    "Press command plus Q to stop me"
    "What do you call a robot that runs into walls?.. WALL - E"
    "I am hungry  feed me code!"
)

run="true"

function get_random() {
  local random_index=$((RANDOM % ${#phrases[@]}))
  local random_phrase=${phrases[$random_index]}
  echo "$random_phrase"
}

function speak() {
  say -v Zarvox "$1"
  echo "$1"
}

speak "virus initialised"

while [ $run = "true" ]; do
  result=$(get_random)
  speak "$result"
  sleep $pause_time
done
