#!/usr/bin/env bash
#
# Perform the insertion of a import guard if not set

. ./str.sh
. ./args.sh

get_file_name() {
  check_arg_count -n get_file_name -eq 1 "$#" || return 1
  #
  local base=${1##*/}
  echo "${base%%.*}"
}

str_to_guard_name() {
  check_arg_count -n str_to_guard_name -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "str_to_guard_name : str can't be empty" >&2 && return 2
  #
  str_join --sep '_' "$(str_constant_case "$1")" "$(head -c 10 /dev/urandom | base32)" "LOADED"
}

has_import_guard() {
  (($# != 1)) && echo "'has_import_guard' expect only 1 argument." >&2 && return 1
  #
  head -n 6 "$1" | grep -qzP '(?m)^\[\[ -n \$\{([[:upper:]_]+_LOADED):-\} \]\] && return\n(.*\n)*?\1=1$' && return
  return 1
}

remove_import_guard() {
  (($# != 1)) && echo "'remove_import_guard' expect only 1 arg." >&2 && return 1
}

insert_import_guard() {
  if (($# != 1)); then
    echo "'insert_import_guard' expect only 1 argument." >&2
    return 1
  fi
  #
}

add_import_guard() {
  check_arg_count -n add_import_guard -gt 0 "$#" || return 1
  #
  local name
  name=$(get_file_name "$1")
  str_to_guard_name "$name"
}

#
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  add_import_guard "$@"
fi
