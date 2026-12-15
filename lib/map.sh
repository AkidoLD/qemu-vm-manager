# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_MAP_BR2OOY2TAMVUHWD3_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _MAP_BR2OOY2TAMVUHWD3_LOADED=1
#
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./message.sh
  source ./stylize.sh
  source ./str.sh
  source ./color.sh
  source ./args.sh
  source ./type.sh
fi

map_opt() {
  check_arg_count -gt 0 -m "No argument passed." "$#" || return 1
  #
  local map_name
  if (($#)) && ! str_start_with -- "$1"; then map_name="$1" && shift; fi
  #
  if [[ -z "$map_name" ]]; then
    error -s map_opt "No map to fill."
    return 1
  elif ! is_defined "$map_name"; then
    error -s map_opt "'$map_name' isn't defined"
    return 1
  elif ! is_map "$map_name"; then
    error -s map_opt "'$map_name' isn't a map"
    return 1
  fi >&2
  #
  local -n map_ref="$map_name"
  local wait_val=0
  local prev_val
  local k
  #
  for arg in "$@"; do
    k="$(str_strip -- "$arg")"
    if str_start_with -- "$arg"; then
      map_ref["$k"]=''
      wait_val=1
    elif ! str_start_with -- "$arg" && ((wait_val)); then
      map_ref["$prev_val"]="$arg"
      wait_val=0
    else
      error -s map_opt "'$arg' isn't a valid option name." >&2
      return 1
    fi
    prev_val="$k"
  done
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  declare -A map=()
  map_opt "$@"
  for k in "${!map[@]}"; do
    echo "$k -> ${map[$k]}"
  done
fi
