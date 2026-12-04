#!/usr/bin/env bash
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
