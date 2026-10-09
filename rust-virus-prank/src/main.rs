use rand::RngExt;
use std::process::Command;
use std::thread::sleep;
use std::time::Duration;
use std::io::Write;

fn get_random<'a>(list: &'a Vec<&'a str>) -> &'a str { // liftime specifiers are weird
    let mut rng = rand::rng();
    // generate random number
    let index = rng.random_range(0..list.len());
    // return phrase
    list[index]
}

fn speak(text: &str) {
    // new Command
    Command::new("say")
        .arg("-v")
        .arg("Zarvox")
        .arg(text)
        .output() // run command
        .expect("Failed to execute command"); // if fail
}

fn main() {
    let pause_time = 10; // time to pause after speaking

    let phrases: Vec<&str> = vec![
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
    ]; // phrases list

    speak("Virus initialised");
    println!("Virus initialised");

    sleep(Duration::from_secs(2)); // wait `2` seconds
    // main loop
    loop {
        // generate random phrase from phrases
        let phrase = get_random(&phrases);

        // speak a random phrase
        speak(&phrase);

        // flush so all things waiting in buffer are printed
        // if not flushed, nothing is printed to the console
        std::io::stdout().flush().expect("Failed to flush stdout");

        // print it
        println!("{}", &phrase);

        // wait
        sleep(Duration::from_secs(pause_time)); // wait `pause_time` seconds
    }
}
