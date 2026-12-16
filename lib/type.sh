# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_TYPE_4M3R6MGG5FMUD2AT_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _TYPE_4M3R6MGG5FMUD2AT_LOADED=1

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./args.sh
  source ./message.sh
  source ./color.sh
  source ./str.sh
  source ./stylize.sh
fi

declare -A _TYPE_CHECK_REGEX=(
  [str]=""
  [int]="^[[:digit:]]+$"
  [float]="^[[:digit:]]+\.[[:digit:]]+$"
  [digit]="^[[:digit:]]+$"
  [alpha]="^[[:alpha:]]+$"
  [alnum]="^[[:alnum:]]+$"
  # [list]=""
)

is_valid_type() {
  if ((!$#)); then
    error -s is_valid_type "No type passed."
    return 2
  elif (($# > 1)); then
    error -s "Only one type is waited."
    return 2
  fi >&2
  #
  [[ -v _TYPE_CHECK_REGEX["$1"] ]]
}

check_type() {
  check_arg_count -eq 2 -m "type and value are waited." "$#" || return 2
  #
  if ! is_valid_type "$1"; then
    error -s check_type "'$1' isn't a valid type. the valid type are : ${!_TYPE_CHECK_REGEX[*]}" >&2
    return 2
  fi
  #
  [[ "$2" =~ ${_TYPE_CHECK_REGEX["$1"]} ]]
}

is_defined() {
  check_arg_count -eq 1 $# || return 2
  declare -p "$1" &>/dev/null
}

is_map() {
  check_arg_count -eq 1 $# || return 2
  #
  local decl
  if ! decl=$(declare -p "$1" 2>/dev/null); then
    error -s is_map "'$1' isn't defined" >&2
    return 2
  fi
  #
  [[ "$decl" =~ ^declare\ -[[:alpha:]]*A ]]
}

is_array() {
  check_arg_count -eq 1 $# || return 2
  #
  local decl
  if ! decl=$(declare -p "$1" 2>/dev/null); then
    error -s is_array "'$1' isn't defined" >&2
    return 2
  fi
  #
  [[ "$decl" =~ ^declare\ -[[:alpha:]]*a ]]
}

is_funct() {
  check_arg_count -eq 1 $# || return 1
  #
  [[ "$(type -t "$1")" == 'function' ]]
}

#
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  check_type "$@"
fi
