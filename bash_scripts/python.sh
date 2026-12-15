#!/bin/bash

# Functions for python

#######################################
# Run python in the current Poetry environment
# Globals:
#   None
# Arguments:
#   args - Arguments passed to python
# Aliases:
#   None
#######################################
porun () { 
  poetry run python "$@"
}

