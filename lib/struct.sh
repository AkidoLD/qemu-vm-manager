#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_STRUCT_OFS2WI3JSW3Y4LUA_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _STRUCT_OFS2WI3JSW3Y4LUA_LOADED=1

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./message.sh
  source ./color.sh
  source ./type.sh
  source ./str.sh
  source ./stylize.sh
  source ./args.sh
  source ./map.sh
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
  local name=''
  local type=''
  local is_req=''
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
  if (($#)) && [[ -z "$name" ]]; then name="$1" && shift; fi
  if (($#)) && [[ -z "$type" ]]; then type="$1" && shift; fi
  : "${type:=str}"
  #
  if (($#)) && [[ -z "$is_req" ]]; then is_req="$1" && shift; fi
  : "${is_req:=1}"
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
  elif [[ -z "${map_name:-}" ]]; then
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
  if ! validate_attr_def "$attr_def"; then
    error -s map_attr_def "'$attr_def' isn't a valid attribut definition format." >&2
    return 1
  fi
  #
  local attr_name="${BASH_REMATCH[1]}"
  local attr_type="${BASH_REMATCH[4]:-str}"
  #
  local is_req=1
  [[ "${BASH_REMATCH[3]:-}" == '::' ]] && is_req=0
  #
  #
  if ! is_valid_type "$attr_type"; then
    error -s fill_struct "'$attr_type' isn't a valid type." >&2
    return 1
  fi

  # Fill the map with retrieve data
  map_ref['name']="$attr_name"
  map_ref['is_req']="$is_req"
  map_ref['type']="$attr_type"
}

ask_attr_val() {
  check_arg_count -eq 3 -m "the attribut name, type and is_req are all required in this order." $# || return 1
  #
  local is_req="$3"
  local req_color=violet
  local req_c='-'
  #
  if ((is_req)); then
    req_color=bright_red
    req_c='?'
  fi
  #
  local name_str="$1"
  local type_str
  local req_str
  #
  type_str="$(stylize -b -c bright_yellow "$2")"
  req_str="$(stylize -b -c "$req_color" "$req_c")"
  #
  printf '(%s) %s < %s > : ' "$req_str" "$name_str" "$type_str" >&2
  local val
  read -r val
  #
  printf '%s' "$val"
}
# init_struct
#
# Allow to fill a structure while validating each attribute value
#
# USAGE:
# init_struct OPTION... VALUE...
# Use `new_attr_def` for build an attribute definition
#
# OPTIONS:
# - -s / --struct-def : It represente the definition of this structure
# - -m / --map : The map where the data will be stored
# - -g / --getter : a function that will be called for get an attribute value if
#    it wasn't passed in parameters. 3 values was passed on this function :
#    - (1) the name of the attribute
#    - (2) the type of the attribute
#    - (3) if the attribut is optional
#
# FLAGS:
#
init_struct() {
  check_arg_count -gt 0 -m "No argument passed." $# || return
  #
  local parsed
  parsed="$(getopt -n init_struct -o 's:m:g:' -l 'struct-def:,map:,getter:' -- "$@")" || return 1
  #
  local struct_def_name
  local map_name
  local getter
  #
  eval set -- "$parsed"
  while true; do
    case "$1" in
      -s | --struct-def)
        struct_def_name="$2"
        shift 2
        ;;
      -g | --getter)
        getter="$2"
        shift 2
        ;;
      -m | --map)
        map_name="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        error -s init_struct "'$1' isn't a valid option" >&2
        return 1
        ;;
    esac
  done
  #
  if [[ "${1:-}" == -- ]]; then shift; fi

  # Arguments checking
  if [[ -z "${struct_def_name:-}" ]]; then
    error -s init_struct "No structure definition passed."
    return 1
  elif ! is_defined "${struct_def_name:-}"; then
    error -s init_struct "'$struct_def_name' isn't defined"
    return 1
  elif ! is_array "${struct_def_name:-}"; then
    error -s init_struct "'$struct_def_name' isn't a array."
    return 1
  elif [[ -z "${map_name:-}" ]]; then
    error -s init_struct "No map to fill."
    return 1
  elif ! is_defined "${map_name:-}"; then
    error -s init_struct "'$map_name' isn't defined"
    return 1
  elif ! is_map "${map_name:-}"; then
    error -s init_struct "'$map_name' isn't a map"
    return 1
  elif [[ -n "${getter:-}" ]] && ! is_funct "$getter"; then
    error -s init_struct "'$getter' isn't a function"
    return 1
  fi >&2
  #
  local -A mapped_opt=()
  map_opt mapped_opt "$@" || return 1
  #
  local -n struct_def_ref="$struct_def_name"
  local -n map_ref="$map_name"
  #
  local attr_def
  for attr_def in "${struct_def_ref[@]}"; do
    local -A attr_data
    map_attr_def attr_data "$attr_def" || return 1
    #
    local value=''
    local attr_name="${attr_data['name']}"
    local attr_type="${attr_data['type']}"
    local is_req="${attr_data['is_req']}"
    #
    if [[ -v mapped_opt["$attr_name"] ]]; then
      value="${mapped_opt["$attr_name"]}"
    else
      value="$($getter "$attr_name" "$attr_type" "$is_req")"
    fi
    #
    if [[ -z "$value" && "$is_req" == 1 ]]; then
      error -s fill_map "attribut '$attr_name'  value is required."
      return 1
    elif [[ -n "$value" ]] && ! check_type "$attr_type" "$value"; then
      error -s init_struct "'$attr_name' must be a $attr_type. '$(stylize -b -c violet "$value")' passed."
      return 1
    fi
    #
    map_ref["$attr_name"]="$value"
  done
  #
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  declare -A user_data=()
  readonly -a user_struct_def=(
    "$(new_attr_def name str)"
    "$(new_attr_def surname str 0)"
    "$(new_attr_def age int)"
    "$(new_attr_def size float 1)"
    "$(new_attr_def weight float 0)"
  )
  #
  getter() {
    local c_req='-'
    (($3)) && c_req='?'
    #
    printf '(%s) %s ( %s ): ' "$c_req" "$1" "$2" >&2
    local value
    read -r value
    #
    printf '%s' "$value"
  }
  #
  init_struct -s user_struct_def -m user_data -g ask_attr_val -- --name Akido --weight 70.5 || exit 1
  for k in "${!user_data[@]}"; do
    echo "$k -> ${user_data[$k]}"
  done
fi
