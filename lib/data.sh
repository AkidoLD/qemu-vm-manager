#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_DATA_Z2OC44FRDUSRSRTJ_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _DATA_Z2OC44FRDUSRSRTJ_LOADED=1

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./message.sh
  source ./color.sh
  source ./type.sh
  source ./str.sh
  source ./stylize.sh
  source ./args.sh
fi

readonly _ATTR_DEF_REGEX='^([[:alpha:]][[:alnum:]-]*)((:{1,2})([[:alpha:]]+)?)?$'

validate_attr_def() {
  if ((!$#)); then
    error -s validate_attr_def "No attribut definition de validate"
    return 1
  elif (($# > 1)); then
    error -s validate_attr_def "only the attribut definition you want to validate is allowed."
    return 1
  fi >&2
  #
  [[ "$1" =~ $_ATTR_DEF_REGEX ]]
}

# Helper to build an attribut definition
new_attr_def() {
  check_arg_count -gt 0 -m "No arguments passed" $# || return 1
  #
  local parsed
  parsed=$(getopt -n new_attr_def -o 'n:t:o' -l 'name:,type:,optional' -- "$@") || return 1
  #
  local name
  local type
  local is_req=1
  #
  eval set -- "$parsed"
  while true; do
    case "$1" in
      -n | --name)
        name="$2"
        shift 2
        ;;
      -t | --type)
        type="$2"
        shift 2
        ;;
      -o | --optional)
        is_req=0
        shift
        ;;
      --)
        shift
        break
        ;;
      *)
        error -s new_attr_def "'$1' isn't a valid option" >&2
        return 1
        ;;
    esac
  done
  #
  if [[ -z "$type" ]] && (($# >= 2)); then
    type="$1"
    shift
  fi
  : "${type:=str}"
  #
  if (($#)) && [[ -z "$name" ]]; then
    name="$1"
    shift
  fi
  #
  if (($#)); then
    error -s new_attr_def "To many arguments passed."
    return 1
  elif [[ -z "$name" ]]; then
    error -s new_attr_def "No attribut name passed. Please check!"
    return 1
  fi >&2
  #
  printf '%s%s%s' "$name" ":$( ((!"$is_req")) && printf '%s' ':')" "$type"
}

# Parse the value of a attribute definition
map_attr_def() {
  check_arg_count -gt 0 -m "No argument passed." $# || return 1
  #
  local parsed
  parsed=$(getopt -n parse_attr_def -o 'm:a:' -l 'map:,attr-def:' -- "$@") || return 1
  #
  local map_name=''
  local attr_def=''
  #
  eval set -- "$parsed"
  while true; do
    case "$1" in
      -m | --map)
        map_name="$2"
        shift 2
        ;;
      -a | --attr-def)
        attr_def="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        error -s map_attr_def "'$1' isn't a valid option" >&2
        return 1
        ;;
    esac
  done
  #
  if (($#)) && [[ -z "${map_name:-}" ]]; then
    map_name="$1"
    shift
  fi
  #
  if (($#)) && [[ -z "${attr_def:-}" ]]; then
    attr_def="$1"
    shift
  fi
  #
  if (($#)); then
    error -s map_attr_def "To many arguments passed. Args : [ $* ]"
    return 1
  elif [[ -z "${attr_def}" ]]; then
    error -s map_attr_def "No attribut def to map."
    return 1
  elif [[ -z "${map_name}" ]]; then
    error -s map_attr_def "No map to fill."
    return 1
  elif ! is_defined "$map_name"; then
    error -s map_attr_def "'$map_name' is not defined."
    return 1
  elif ! is_map "$map_name"; then
    error -s map_attr_def "'$map_name' isn't a map."
    return 1
  fi >&2
  #
  local -n map_ref="$map_name"

  #Retrieve data
  local -a data
  IFS=':' read -ra data <<<"$attr_def"
  if ! check_arg_count -gt 0 -lt 4 -m "$(stylize -b -c blue "'$attr_def'") isn't a valid attribute definition format." "${#data[@]}"; then
    return 2
  elif [[ -z "${data[0]}" ]]; then
    echo "No attribut name found on '$attr_def'"
    return 2
  fi >&2
  #
  local attr="${data[0]}"
  local attr_type=str
  local is_req=1
  #
  local data_size="${#data[@]}"
  #
  if ((data_size == 2)); then
    if [[ -z "${data[1]}" ]]; then
      is_req=0
    else
      attr_type="${data[1]}"
    fi
  elif ((data_size == 3)); then
    if [[ -n "${data[1]}" ]]; then
      error -s fill_map "'$attr_def' isn't a valid attribut definition." >&2
      return 1
    fi
    #
    is_req=0
    attr_type="${data[2]}"
  fi
  #
  if ! is_valid_type "$attr_type"; then
    error -s fill_map "'$attr_type' isn't a valid type." >&2
    return 1
  fi

  # Fill the map with retrieve data
  map_ref['attr']="$attr"
  map_ref['is_req']="$is_req"
  map_ref['type']="$attr_type"
}

# fill_map
#
# Allow to fill a map by recover each argument value
#
# Values are obtained by reading `&0` (key=value) or
#
# Parameters:
# - -m / --map or the first parameter: The map where the data will be stored
# - The remaining arguments are the data to load
#
# Arguments
# You can define the type of an attribute by placing `:` next by the type of
# the value your need. Ex : fill_map -i -m user_data name:str age:int password:alnum
# You can also define the value optional by putting `::` after the value name
# Ex : fill_map -i data name:str birth_date::str
# If no value type are passed, the default type is `str`
fill_map() {
  local parsed
  parsed=$(getopt -n fill_map -o 'm:o' -l 'map:,override' -- "$@") || return 2
  #
  local -n map_ref
  local override=0
  #
  eval set -- "$parsed"
  while true; do
    case "$1" in
      -o | --override)
        override=1
        shift
        ;;
      -m | --map)
        map_ref="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        error -s fill_map "'$1' isn't a valid option." >&2
        return 2
        ;;
    esac
  done
  #
  if [[ -z ${map_ref:-} && $# -gt 0 ]]; then map_ref="$1" && shift; fi
  if [[ -z ${!map_ref:-} ]]; then
    error -s fill_map "No map to fill."
    return 2
  elif ! is_defined "${!map_ref}"; then
    error -s fill_map "the map '${!map_ref}' was not found"
    return 2
  elif [[ "${map_ref@a}" != A ]]; then
    error -s fill_map "'${!map_ref} isn't a map."
    return 2
  fi >&2
  #
  check_arg_count -gt 0 -m "No attribut to recover." "$#" || return 2
  #
  for attr_def in "$@"; do
    # If the value is already define, skip it if override is disable
    local -A attr_data
    if ! map_attr_def attr_data "$attr_def"; then
      error -s fill_map "Failed to parse '$attr_def'." >&2
      return 1
    fi
    #
    local attr="${attr_data['attr']}"
    local attr_type="${attr_data['type']}"
    local is_req="${attr_data['is_req']}"
    #
    if [[ -v map_ref["$attr"] ]] && ((!override)); then continue; fi
    #
    local value
    printf '%s' "- $attr ( $attr_type ): "
    read -r value
    #
    if [[ -z "$value" && "$is_req" == 1 ]]; then
      error -s fill_map "attribut '$attr'  value is required."
      return 1
    elif [[ -n "$value" ]] && ! check_type "$attr_type" "$value"; then
      error -s fill_map "'$value' isn't a '$attr_type'"
      return 1
    fi >&2
    #
    #
    map_ref["$attr"]="$value"
  done
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  declare -A map=(
    [surname]="Alex"
  )
  fill_map map "$(new_attr_def name)" surname::str age:int size::float "$(new_attr_def -o -t float weight)" "$@" || exit 1
  for k in "${!map[@]}"; do
    echo "$k -> ${map["$k"]}"
  done
fi
