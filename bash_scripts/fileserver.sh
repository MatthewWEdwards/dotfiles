#!/bin/bash

# Functions for the msys fileserver

#######################################
# Fetch a file from the fileserver running on the desktop host and print it
# to stdout
# Globals:
#   FILESERVER_PORT
# Arguments:
#   path - The path of the file on the fileserver
# Aliases:
#   None
#######################################
fsget() {
  (
    SERVER_IP=192.168.0.100
    curl http://$SERVER_IP:$FILESERVER_PORT/$1
  )
}
