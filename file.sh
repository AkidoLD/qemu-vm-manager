#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_FILE_TKKKSLDGTXIKHWWK_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _FILE_TKKKSLDGTXIKHWWK_LOADED=1
#
# Provide helper for file manipulation

get_file_name() {
  check_arg_count -n get_file_name -eq 1 "$#" || return 1
  #
  local base=${1##*/}
  echo "${base%%.*}"
}

file_exist() {
  check_arg_count -n file_exist -eq 1 "$#" || return 1
  #
  [[ -e "$1" ]] && return 0
  return 1
}
