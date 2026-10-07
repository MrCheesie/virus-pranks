#!/usr/bin/env zsh

# filename to prevent hardcoding
file="virus.main.kts"

# check for kotlin
if ! command -v kotlin -h &> /dev/null; then
  tput setaf 1 # read
  echo "Kotlin not installed."
  sleep 1
  echo "exiting"
  tput sgr0 # reset color
else 
# check if file exists
  if [[ -f "$file" ]]; then
    tput setaf 2 # green
    echo "virus.main.kts found"
    sleep 2
    # check if file is executable
    if [[ -x "$file" ]]; then
      echo "script is executable"
      sleep 1
      echo "executing script..."
      sleep 1
      echo "./$file"
      sleep 1
      tput sgr0
      printf "\n==== KOTLIN SCRIPT ====\n"
      ./"$file"

      # if not executable, make it executable
    else
      tput setaf 3 # yelloe
      echo "script not executable"
      sleep 1
      echo "chmod +x $file"
      tput sgr0
      chmod +x $file
      sleep 1
  
    fi
    # else, exit
  else
    tput setaf 1 # red
    echo "virus.main.kts not found"
    sleep 2
    echo "download script from here"
    tput sgr0
    sleep 1
    # open URL in browser
    open https://www.example.com
    echo "exiting..."
  fi
fi