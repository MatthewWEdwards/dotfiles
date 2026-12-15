#!/bin/bash

# Git utility functions

#######################################
# "git one line" - Show a git log with each commit on one line of text
# Globals:
#   None
# Arguments:
#   args - (Optional) Additional arguments passed to git log
# Aliases:
#   None
#######################################
gol() {
  git log --oneline $@
}

#######################################
# "git one diff" - Show the diff between a rev and its parent
# Globals:
#   None
# Arguments:
#   rev - (Optional) The rev to diff. If omitted, show the diff of the working tree against HEAD
# Aliases:
#   None
#######################################
god() {
  rev="$1"
  test -z $rev && { git diff HEAD ; return 0; }
  git diff $rev~1 $rev
}
