#!/usr/bin/env bash
#
[[ -n ${_PARSE_PARAMS_LOADED:-} ]] && return
_PARSE_PARAMS_LOADED=1
#
#
declare -a _parsed::params
declare -A _parsed::opts

is_opt(){  
  [[ "$1" == -* ]] || return 1
}

_parse_params::usage(){
  cat <<EOF
  Allows you to pass the parameters of a function.
  When the parsing was performed, you can access to your parsed parameters
  in the variable _parsed::params and _parsed::opts
EOF
}

parse_params(){
  local values
  local opt_with_val
  #
  if (( ${#@} == 1 )); then
    values=$1
  elif (( ${#@} == 2 )); then
    [[ "$1" != "--opt-with-val" ]] && echo "invalid opt : '$1' isn't a valid opt">&2 && return 1
    opt_with_val=1
    values=$2
  else
    echo "'parse_params' expect a maximum of 2 params">&2
    _parse_params::usage>&2
    return 1
  fi

  # Reset params and opts
  _parsed::params=()
  _parsed::opts=()

  #
  local wait_opt_val=false
  local _prev_value
  #
  for value in "$values"; do
    if is_opt "$value"; then
      _parsed::opts["$value"]=""
      _prev_value=$value
      #    
      wait_opt_val="true"
    else
      if [[ $wait_opt_val == "false" ]]; then
        _parsed::params+=("$value")
        continue
      fi
      #
      _parsed::opts["$_prev_value"]=$value
      wait_opt_val="false"
    fi
  done
}
