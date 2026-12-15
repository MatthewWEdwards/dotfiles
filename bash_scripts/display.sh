#!/bin/bash

# Functions for managing display configurations

#######################################
# Set display settings for the desktop setup: DP-0 as primary, HDMI-0 in portrait to its right
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
displayd () { 
  xrandr \
    --output DP-0 \
    --mode 2560x1440 \
    --primary \
    --output HDMI-0 \
    --mode 2560x1440 \
    --pos 2560x0 \
    --rotate left
}

#######################################
# Set display settings for the TV setup: HDMI-0 mirrors DP-0
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
displaytv () { 
  xrandr \
    --output DP-0 \
    --mode 2560x1440 \
    --primary \
    --output HDMI-0 \
    --same-as DP-0
}
