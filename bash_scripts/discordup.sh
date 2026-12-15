#!/bin/bash

# discordup utility function

#######################################
# Install the most recent version of the discord .deb package from the Downloads directory
# Globals:
#   HOME
# Arguments:
#   None
# Aliases:
#   None
#######################################
discordup() {
  sudo dpkg -i "$(ls $HOME/Downloads/discord-* | sort -V | tail -n 1)"
}
