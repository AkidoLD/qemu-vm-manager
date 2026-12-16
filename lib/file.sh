#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_FILE_TKKKSLDGTXIKHWWK_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _FILE_TKKKSLDGTXIKHWWK_LOADED=1
#
# Provide helper for file manipulation

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./args.sh
  source ./str.sh
fi

#
get_file_name() {
  check_arg_count -n get_file_name -eq 1 "$#" || return 1
  #
  local base=${1##*/}
  echo "${base%%.*}"
}

file_ext() {
  check_arg_count -eq 1 $# || return 1
  #
  printf '%s' "${1##*.}"
}

file_exist() {
  check_arg_count -n file_exist -eq 1 "$#" || return 1
  #
  [[ -e "$1" ]] && return 0
  return 1
}

normalize_filename() {
  check_arg_count -eq 1 $# || return 1
  #
  str_lower "$(str_unaccent "$(str_strip "$1")")" |
    sed 's/[[:space:]]\+/-/g'
}
