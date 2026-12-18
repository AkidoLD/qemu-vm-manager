#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_STR_DCJWJZTDHXTLRNXM_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _STR_DCJWJZTDHXTLRNXM_LOADED=1

# Provide helpers for string formating
#

str_upper() {
  (($# != 1)) && echo "'str_upper' expect only 1 argument." >&2 && return
  #
  printf '%s' "$1" | tr '[:lower:]' '[:upper:]'
}

str_lower() {
  (($# != 1)) && echo "'str_lower' expect only 1 argument." >&2 && return
  #
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

str_unaccent() {
  ((${#@} != 1)) && echo "str_unaccent expect 1 argument." >&2 && return 1
  #
  printf '%s' "$1" | iconv -f UTF-8 -t ASCII//TRANSLIT
}

str_slugify() {
  ((${#@} != 1)) && echo "str_slugify expect 1 argument." >&2 && return 1
  #
  printf '%s' "$(str_unaccent "$1")" |
    tr '[:upper:]' '[:lower:]' |
    sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
}

str_constant_case() {
  (($# != 1)) && echo "'str_constant_case' expect 1 argument." >&2 && return 1
  #
  str_upper "$(str_snake "$(str_unaccent "$1")")" | tr -s '_'
}

str_snake() {
  ((${#@} != 1)) && echo "str_snake expect 1 argument." >&2 && return 1
  #
  printf '%s' "$(str_unaccent "$1")" |
    sed -E 's/[^a-z0-9]+/_/g; s/^_+|_+$//g'
}

str_contains() {
  ((${#@} != 2)) && echo "str_contains expect 2 args." >&2 && return 1
  #
  [[ "$1" == *"$2"* ]] && return
  return 1
}

str_start_with() {
  ((${#@} != 2)) && echo "'str_start_with' expect 2 arguments" >&2 && return 1
  #
  [[ "$2" =~ ^$1.+ ]] && return
  return 1
}

str_join() {
  (($# < 1)) && echo "No enought arguments. minimum 1 arguments are required." >&2 && return 1
  #
  local sep=" "

  # Parsing of parameters
  local parsed
  if ! parsed=$(getopt -o "s:r:" -l "sep:,ref:" -n "str_join" -- "$@"); then return 1; fi
  #
  eval set -- "$parsed"

  while true; do
    case $1 in
      -s | --sep)
        sep="$2"
        shift 2
        ;;
      -r | --ref)
        [[ ! -v "$2" ]] && echo "ref '$2' is not exist." >&2 && return 1
        local -n _ref="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        echo "Failed to parse parameters" >&2
        return 1
        ;;
    esac
  done
  # Inject ref values into parameters
  [[ -v _ref ]] && set -- "$@" "${_ref[@]}"
  #
  local final_str=""
  local i
  for ((i = 1; i <= $#; i++)); do
    ((i != 1)) && final_str+=$sep
    final_str+="${!i}"
  done
  #
  echo "$final_str"
}

str_strip() {
  (($# == 0)) && echo "str_strip : no arguments passed." >&2 && return 1
  (($# > 2)) && echo "str_strip : 1 or 2 arguments allowed" >&2 && return 1
  #
  local sep=" "
  (($# == 2)) && sep=$1 && shift
  #
  local s=$1
  #
  printf '%s' "$s" | sed -E "s/^(${sep})+//; s/(${sep})+\$//"
}

str_escape() {
  if (($# != 1)); then
    echo "[ str ] : 1 argument is expected, the string you want to escape. '$#' passed." >&2
    return 1
  fi
  #
  printf '%s' "$1" | sed 's/[][\*^$.]/\\&/g'
}
#
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  # declare -a tab=(manger boire sauter)
  str_join "$@" #--ref tab
fi
