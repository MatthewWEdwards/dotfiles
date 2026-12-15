#!/bin/bash

# Utility scripts and global variables for msys

#######################################
# Copy file from desktop system to local
# Globals:
#   DESKTOP_IP
# Arguments:
#   file - The file to copy from the desktop
#   dest - The destination on the local system to save the file
# Aliases:
#   scpfd
#######################################
from_desktop() {
  # Files
  file=$1
  dest=$2
  scp -r $DESKTOP_IP:$file $dest
}
alias scpfd="from_desktop"

#######################################
# Copy file from local to desktop system
# Globals:
#   DESKTOP_IP
# Arguments:
#   file - The local file to copy to the desktop
#   dest - The destination on the desktop to save the file
# Aliases:
#   scptd
#######################################
to_desktop() {
  # Files
  file=$1
  dest=$2
  scp -r $file $DESKTOP_IP:$dest
}
alias scptd="to_desktop"

#######################################
# Log into the desktop host
# Globals:
#   DESKTOP_IP
# Arguments:
#   None
# Aliases:
#   logd
#######################################
login_desktop() {
  ssh -X $DESKTOP_IP
}
alias logd="login_desktop"

#######################################
# Copy file from server host
# Globals:
#   SERVER_IP
# Arguments:
#   file - The file to copy from the server
#   dest - The destination on the local system to save the file
# Aliases:
#   scpfs
#######################################
from_server() {
  # Files
  file=$1
  dest=$2
  scp -r $SERVER_IP:$file $dest
}
alias scpfs="from_server"

#######################################
# Copy file from local to server host
# Globals:
#   SERVER_IP
# Arguments:
#   file - The local file to copy to the server
#   dest - The destination on the server to save the file
# Aliases:
#   scpts
#######################################
to_server() {
  # Files
  file=$1
  dest=$2
  scp -r $file $SERVER_IP:$dest
}
alias scpts="to_server"

#######################################
# Log into server host
# Globals:
#   SERVER_IP
# Arguments:
#   None
# Aliases:
#   logs
#######################################
login_server() {
  ssh -X mserver@$SERVER_IP
}
alias logs="login_server"

#######################################
# Copy file from local to VM host
# Globals:
#   VMS_IP
# Arguments:
#   file - The local file to copy to the VM host
#   dest - The destination on the VM host to save the file
# Aliases:
#   scptv
#######################################
to_vms() {
  # Files
  file=$1
  dest=$2
  scp -r $file $VMS_IP:$dest
}
alias scptv="to_vms"

#######################################
# Log into VM host
# Globals:
#   VMS_IP
# Arguments:
#   None
# Aliases:
#   logv
#######################################
login_vms() {
  ssh -X $VMS_IP
}
alias logv="login_vms"
