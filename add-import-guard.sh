#!/usr/bin/env bash
#
# Perform the insertion of a import guard if not set

. ./str.sh
. ./args.sh
. ./file.sh

get_guard_name() {
  check_arg_count -n get_guard_name -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "get_guard_name : 'filename' can't be empty" >&2 && return 2
  #
  str_join -s _ \
    "_$(str_constant_case "$1")" \
    "$(head -c 10 /dev/urandom | base32)" \
    "LOADED"
}

get_guard_script() {
  check_arg_count -n get_guard_script -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "get_guard_script : guard_name is empty." >&2 && return 1
  #
  cat <<EOF
# Auto-generated import guard
[[ -n "\${${1}:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly ${guard_name}=1

EOF
}

has_import_guard() {
  check_arg_count -n has_import_guard -eq 1 "$#" || return 1
  #
  head -n 6 "$1" | grep -qzP '(?m)^\[\[ -n \$\{([[:upper:]_]+_LOADED):-\} \]\] && return\n(.*\n)*?\1=1$' && return
  return 1
}

remove_import_guard() {
  check_arg_count -n remove_import_guard -eq 1 "$#" || return 1
  #
}

insert_import_guard() {
  check_arg_count -n insert_import_guard -eq 1 "$#" || return 1
  #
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
