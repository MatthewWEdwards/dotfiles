#!/bin/bash

# Functions for colorshifting monitors

#######################################
# List the names of all connected monitors
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
monitors()  {
  xrandr -q | grep -E '([^\s]*) connected' | grep -v "None" | cut -f 1 -d ' '
}

#######################################
# Set brightness and hue to night on all monitors
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
night() {
  local RGB="1.0:0.75:0.50"
  local BRIGHTNESS=".8"
  for m in $(monitors) ;
  do
    xrandr --output $m --gamma $RGB --brightness $BRIGHTNESS
  done
}

#######################################
# Set brightness and hue to dark night on all monitors
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
dnight() {
  local RGB="1.0:0.6:0.4"
  local BRIGHTNESS=".3"
  for m in $(monitors) ;
  do
    xrandr --output $m --gamma $RGB --brightness $BRIGHTNESS
  done
}

#######################################
# Reset brightness and hue to day (no color shift, full brightness) on all monitors
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
day() {
  local RGB="1.0:1.0:1.0"
  local BRIGHTNESS="1"
  for m in $(monitors) ;
  do
    xrandr --output $m --gamma $RGB --brightness $BRIGHTNESS
  done
}

#######################################
# Set the hue and brightness of all monitors to arbitrary values. Defaults to a
# night shift if the globals are unset.
# Globals:
#   RGB - The hue as R:G:B floats, e.g. 1.0:0.6:0.4. Defaults to 1.0:0.6:0.4
#   BRIGHTNESS - A 0.0 - 1.0 float for the screen brightness. Defaults to .50
# Arguments:
#   None
# Aliases:
#   None
#######################################
color() {
  RGB=${RGB:=1.0:0.6:0.4}
  BRIGHTNESS=${BRIGHTNESS:=.50}
  for m in $(monitors) ;
  do
    xrandr --output $m --gamma $RGB --brightness $BRIGHTNESS
  done
}
