#!/usr/bin/env bash
#
# Provide helper for display message
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_MESSAGE_3SWYQNW2P5IZUQDP_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _MESSAGE_3SWYQNW2P5IZUQDP_LOADED=1
#
#
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./color.sh
  source ./stylize.sh
  source ./str.sh
fi

readonly -A MSG_TYPE_COLOR=(
  [info]=bright_blue
  [warn]=orange
  [error]=bright_red
)

#
message() {
  show_error() {
    if (($# != 1)); then
      {
        stylize -b -c red "[ show_error ] : "
        echo "only 1 args are required."
      } >&2
      return 1
    fi
    #
    {
      stylize -b -c red "[ message ] : "
      echo "$1"
    } >&2
  }
  #
  local parsed
  parsed=$(getopt -n message -o 's:m:' -l 'sender:,message:,info,warn,error' -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local message
  local sender
  local type="info"
  #
  while true; do
    case "$1" in
      -s | --sender)
        sender="$2"
        shift 2
        ;;
      -m | --message)
        message="$2"
        shift 2
        ;;
      --info | --warn | --error)
        type="$(str_strip '--' "$1")"
        shift
        ;;
      --)
        shift
        break
        ;;
      *)
        show_error "$1 isn't a valid argument"
        return 1
        ;;
    esac
  done
  #
  if [[ -z ${message:-} && $# -gt 0 ]]; then message="$1" && shift; fi
  #
  if (($#)); then
    show_error "To many arguments passed. Only 1 is required"
    return 1
  elif [[ -z ${message:-} ]]; then
    show_error "No message passed. Use -m / --message or passe it at the as a parameter."
    return 1
  elif [[ -z ${sender:-} ]]; then
    show_error "No sender passed. Use -s or --sender to define it."
    return 1
  elif [[ ! -v MSG_TYPE_COLOR[$type] ]]; then
    show_error "'$type' isn't a valid message type"
    return 1
  fi >&2
  #
  local type_color=${MSG_TYPE_COLOR[$type]}

  stylize -b -c "$type_color" "[ $sender ] : "
  echo "$message"
}

error() {
  message "$@" --error
}

warn() {
  message "$@" --warn
}

info() {
  message "$@" --info
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  message "$@"
fi
