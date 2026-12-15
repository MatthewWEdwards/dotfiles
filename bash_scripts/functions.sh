#!/bin/bash

# Functions for finding and editing my custom bash functions

#######################################
# Index the custom bash functions defined in the scripts directory. Prints one
# line per function with the tab-separated fields: name, description, file,
# definition line, first line of the docstring, last line of the function
# Globals:
#   SCRIPTS_DIR - The directory the custom bash scripts are loaded from.
#                 Defaults to $HOME/.bash_scripts
# Arguments:
#   None
# Aliases:
#   None
#######################################
_fnindex() {
  awk '
    FNR == 1 { indoc = 0; desc = ""; insection = 0; start = 0; pending = 0 }

    # Docstring delimiter: opens or closes a docstring
    /^#######/ {
      if (!indoc) { indoc = 1; desc = ""; insection = 0; start = FNR }
      else { indoc = 0 }
      next
    }

    # Docstring body: description lines come before the first section header
    indoc {
      if ($0 ~ /^#[[:space:]]*(Globals|Arguments|Aliases|Outputs|Returns):/) insection = 1
      else if (!insection) {
        line = $0
        sub(/^#[[:space:]]*/, "", line)
        if (line != "") desc = (desc == "" ? line : desc " " line)
      }
      next
    }

    # Function definition
    /^[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\(\)/ {
      name = $0
      sub(/[[:space:]]*\(\).*/, "", name)
      fstart = (start ? start : FNR)
      if ($0 ~ /}[[:space:]]*$/) print name "\t" desc "\t" FILENAME "\t" FNR "\t" fstart "\t" FNR
      else { pending = 1; pname = name; pdesc = desc; pline = FNR; pstart = fstart }
      desc = ""; start = 0
      next
    }

    # End of a multi-line function
    pending && /^}/ {
      print pname "\t" pdesc "\t" FILENAME "\t" pline "\t" pstart "\t" FNR
      pending = 0
      next
    }

    # Any other code between a docstring and a function detaches the docstring
    !pending && !/^[[:space:]]*$/ { desc = ""; start = 0 }
  ' "${SCRIPTS_DIR:-$HOME/.bash_scripts}"/*.sh
}

#######################################
# Open the file a custom bash function is defined in with vim, with the cursor
# on the function's definition. The file is re-sourced when vim exits so that
# changes take effect immediately. Aliases of custom functions are resolved to
# the function they call.
# Globals:
#   SCRIPTS_DIR - The directory the custom bash scripts are loaded from.
#                 Defaults to $HOME/.bash_scripts
# Arguments:
#   name - The name of the custom bash function (or an alias of one) to edit
# Aliases:
#   None
#######################################
fnedit() {
  local name=$1
  if [ -z "$name" ]; then
    echo "Usage: fnedit <function>" >&2
    return 1
  fi

  # Resolve an alias (e.g. logd -> login_desktop) to the function it calls
  if [ -n "${BASH_ALIASES[$name]}" ]; then
    local target=${BASH_ALIASES[$name]%% *}
    echo "$name is an alias for $target"
    name=$target
  fi

  local file line
  IFS=$'\t' read -r file line < <(_fnindex | awk -F'\t' -v n="$name" '$1 == n { print $3 "\t" $4; exit }')
  if [ -z "$file" ]; then
    echo "fnedit: '$name' is not a custom bash function" >&2
    return 1
  fi

  vim "+$line" "$file"
  source "$file"
}

#######################################
# Interactively search all custom bash functions by name and description with
# fzf, previewing each function's docstring and source. Press enter to open the
# selected function with fnedit. Requires fzf.
# Globals:
#   SCRIPTS_DIR - The directory the custom bash scripts are loaded from.
#                 Defaults to $HOME/.bash_scripts
# Arguments:
#   query - (Optional) The initial search query
# Aliases:
#   None
#######################################
fnsearch() {
  if ! command -v fzf > /dev/null; then
    echo "fnsearch: fzf is required. Install it with: sudo apt install fzf" >&2
    return 1
  fi

  local selection
  selection=$(_fnindex | fzf \
    --delimiter=$'\t' \
    --with-nth=1,2 \
    --tabstop=20 \
    --query="$*" \
    --prompt='fn> ' \
    --header='enter: edit in vim | esc: quit' \
    --preview='echo {3}:{4}; echo; sed -n {5},{6}p {3}' \
    --preview-window='right,50%,wrap')
  [ -z "$selection" ] && return 0

  fnedit "${selection%%$'\t'*}"
}
