#!/bin/bash

# Functions for Google Chrome

#######################################
# Open a file in Google Chrome
# Globals:
#   None
# Arguments:
#   file - The path of the file to open in Chrome
# Aliases:
#   None
#######################################
bopen() {
  file=$1
  google-chrome "$file"
}
