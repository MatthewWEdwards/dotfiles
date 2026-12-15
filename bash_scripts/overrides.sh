#!/bin/bash

# Overridden commands

#######################################
# Override ssh with the -X flag for X11 forwarding (clipboard passthrough)
# Globals:
#   None
# Arguments:
#   None
# Aliases:
#   None
#######################################
alias ssh="ssh -X" 
