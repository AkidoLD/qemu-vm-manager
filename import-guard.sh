#!/usr/bin/env bash
#
#  Perform the insertion of a import guard if not set

# Check if the import guard already exist
import_guard_exist(){
  (( ${$@} != 1 )) && echo "1 argument is expected. ${@:-0} passed.">&2 && return 1
  #
  local filepath=$(realpath "$1")
  [[ ! -e "$filepath" ]] && echo "File '$filepath' doesn't exist.">&2 && return 2
  #
  
}
