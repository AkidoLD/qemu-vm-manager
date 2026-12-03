#!/usr/bin/env bash
#

. ./str.sh

check_arg_count() {
  local parsed
  parsed=$(getopt -a -o "n:" -l "gt:,lt:,eq:,ne:,name:" -n "check_arg_count" -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local name
  local -A opts
  #
  while true; do
    case $1 in
      -n | --name)
        name=$2
        shift 2
        ;;
      --gt | --lt | --eq | --ne)
        opts["${1##*-}"]="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        echo "check_arg_count : '$1' is an invalid option" >&2
        return 2
        ;;
    esac
  done
  #
  if (($# == 0)); then
    echo "check_arg_count : No arg number passed" >&2
    return 2
  elif (($# > 1)); then
    echo "'check_arg_count' wait only 1 parameter." >&2
    return 2
  else
    [[ ! "$1" =~ ^[0-9]+$ ]] && echo "check_arg_count : $1 is not a number" && return 1
  fi

  #
  [[ -z ${name:-} ]] && echo "check_arg_count : -n or --name option is required" >&2 && return 5
  #
  case ${#opts[@]} in
    0)
      echo "$name : No operator was passed." >&2
      return 5
      ;;
    1)
      if [[ -v opts[eq] ]]; then
        (($1 == opts[eq])) && return
        echo "$name : only 1 argument is expected. $1 passed." >&2
        return 1
      elif [[ -v opts[ne] ]]; then
        (($1 != opts[ne])) && return
        echo "$name : $1 isn't a valid number of parameter." >&2
        return 1
      elif [[ -v opts[lt] ]]; then
        (($1 < opts[lt])) && return
        echo "$name : argument number must be less than ${opts[lt]}. $1 passed" >&2
        return 1
      elif [[ -v opts[gt] ]]; then
        (($1 > opts[gt])) && return
        echo "$name : argument number must be great than ${opts[gt]}. $1 passed" >&2
        return 1
      else
        echo "check_arg_count : ${!opts[*]} is an invalid." >&2
        return 1
      fi
      ;;
    *)
      if [[ ${#opts[@]} == 2 && -v opts[lt] && -v opts[gt] ]]; then
        (($1 < opts[lt] && $1 > opts[gt])) && return
        echo "$name : argument number must be between ${opts[gt]} and ${opts[lt]}. $1 passed" >&2
        return 1
      else
        echo "check_arg_count : only 'gt' and 'lt' can be used together." >&2
        echo "( $(str_join -s ' ,' "${!opts[@]}") ) are not compatible. " >&2
        return 1
      fi
      ;;
  esac
  #
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  check_arg_count "$@"
fi
