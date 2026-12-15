#!/bin/bash

# html formatter utility function

#######################################
# Format HTML files in place with tidy
# Globals:
#   None
# Arguments:
#   files - The HTML files to format. Additional tidy options may also be passed
# Aliases:
#   None
#######################################
htmltidy() {
  tidy -q -i -m -w 160 -ashtml -utf8 $@
}
