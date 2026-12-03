#!/usr/bin/env bash
#
# Provide helper for file manipulation

get_file_name() {
  check_arg_count -n get_file_name -eq 1 "$#" || return 1
  #
  local base=${1##*/}
  echo "${base%%.*}"
}
