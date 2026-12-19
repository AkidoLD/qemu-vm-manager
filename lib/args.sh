#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_ARGS_BMG4MVHMEN5GDGEK_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _ARGS_BMG4MVHMEN5GDGEK_LOADED=1
#

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./str.sh
  source ./message.sh
  source ./style.sh
  source ./color.sh
  source ../src/theme.sh
fi

#
check_arg_count() {
  local parsed
  parsed=$(getopt -a -o "n:m:" -l "gt:,lt:,eq:,ne:,name:,message:" -n "check_arg_count" -- "$@") || return 2
  #
  eval set -- "$parsed"
  #
  local name
  local message
  local -A opts
  #
  if ((${#FUNCNAME[@]} > 1)); then name="${FUNCNAME[1]}"; fi
  #
  while true; do
    case $1 in
      -n | --name)
        name=$2
        shift 2
        ;;
      -m | --message)
        message=$2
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
        error -s check_arg_count "'$1' isn't a valid option" >&2
        return 2
        ;;
    esac
  done
  #
  if (($# == 0)); then
    error -s check_arg_count "No arg number passed"
    return 2
  elif (($# > 1)); then
    error -s check_arg_count "Wait only 1 parameter."
    return 2
  else
    if [[ ! "$1" =~ ^[0-9]+$ ]]; then
      error -s check_arg_count "$1 is not a number"
      return 2
    fi
  fi >&2

  #
  if [[ -z ${name:-} ]]; then
    error -s check_arg_count "No $(stylize -b -c bright_blue name) found. Use -n or --name for set it." >&2
    return 1
  fi
  #
  show_error() {
    if (($# != 1)); then
      error -s show_error "only 1 argument is allowed." >&2
      return 1
    fi
    #
    error -s "$name" "${message:-$1}"
  }
  #
  case ${#opts[@]} in
    0)
      error -s check_arg_count "No operator was passed."
      return 1
      ;;
    1)
      if [[ -v opts[eq] ]]; then
        (($1 == opts[eq])) && return
        show_error "only 1 argument is expected. $1 passed."
        return 1
      elif [[ -v opts[ne] ]]; then
        (($1 != opts[ne])) && return
        show_error "$1 isn't a valid number of parameter.}"
        return 1
      elif [[ -v opts[lt] ]]; then
        (($1 < opts[lt])) && return
        show_error "argument number must be less than ${opts[lt]}. $1 passed."
        return 1
      elif [[ -v opts[gt] ]]; then
        (($1 > opts[gt])) && return
        show_error "argument number must be great than ${opts[gt]}. $1 passed."
        return 1
      else
        error -s check_arg_count "${!opts[*]} is an invalid."
        return 1
      fi
      ;;
    *)
      if [[ ${#opts[@]} == 2 && -v opts[lt] && -v opts[gt] ]]; then
        (($1 < opts[lt] && $1 > opts[gt])) && return
        show_error "argument number must be between ${opts[gt]} and ${opts[lt]}. $1 passed"
        return 1
      else
        echo "check_arg_count : only 'gt' and 'lt' can be used together."
        echo "( $(str_join -s ' ,' "${!opts[@]}") ) are not compatible. "
        return 1
      fi
      ;;
  esac >&2
  #
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  launch="$1"
  shift
  #
  case "$launch" in
    check_arg_count) check_arg_count "$@" ;;
    *) echo "No function named '$launch'." && exit 1 ;;
  esac
fi
