#!/usr/bin/env kotlin

// ^ shebang


/*
* NOTE:
* This script uses the `say` command with the Zarvox voice to transcribe text to speech,
* only found in Mac OS X 10.4 Tiger or later.
* The script will not work in Windows, Linux or macOS versions below 10.4.
*/


/*
* INSTRUCTIONS:
* Run with ./virus.main.kts
* If there is `Error: file not executable`,
* make it executable with `chmod +x virus.main.kts`.
*/

fun speak(text: String) {
    val command = arrayOf("say", "-v", "Zarvox", text)

    // Create a ProcessBuilder
    val processBuilder = ProcessBuilder(*command)

    // Start the process
    val process = processBuilder.start()

    // wait for finish
    process.waitFor()
    println(text)
}

fun main() { // main func

    val PAUSE_TIME = 5_000; 5 secs

    val phrases = arrayOf( // list of phrases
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
        "I am hungry, feed me code!"
    )

    var run = true

    // init virus
    speak("Virus initialised")
    Thread.sleep(2000) // wait 2 secs

    // main loop
    while (run) {
        try {
            speak(phrases.random())
            Thread.sleep(PAUSE_TIME) // wait 5 secs
        } catch (e: InterruptedException){ // if ^C happens
            speak("Evil laughter fades away... for now.")
            println("Evil laughter fades away... for now.")
            run = false
        } catch(e: Exception) { // other errors
            println("A problem occurred: ${e.message}")
            run = false
        }
    }

}

// for some reason, main() must be called explicitly.
// If kotlin sucks this bad, how much would java suck?

main() // Call explicitly because it's a Kotlin script for some reason.
