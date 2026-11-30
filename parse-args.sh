#!/usr/bin/env bash
#
[[ -n ${_PARSE_PARAMS_LOADED:-} ]] && return
_PARSE_PARAMS_LOADED=1


is_opt(){  
  [[ "$1" == -* ]] || return 1
}

parse_args_usage(){
  cat <<EOF
  Allows you to pass the parameters of a function.
  When the parsing was performed, you can access to your parsed parameters
  in the variable params and opts
EOF
}

check_args_nbr_usage(){
  cat <<EOF
     usage : command args_number [args_list] or
             command min_args_nbr max_args_nbr [args_list]
EOF
}

check_args_nbr(){
  local args_nbr=${#@}
  if (( $args_nbr < 2 || $args_nbr > 3 )); thenn
    echo "'check_args_nbr' expect 2 or 3 paramaters">&2
    echo "usage : command args_number [args_list]">&2
    echo "'check_args_number' expect 2 or 3 paramaters">&2
    return 1
  fi
  #
  if (( $args_nbr == 2 )); then
    (( ${#2} != $1 )) && return 1
    return
  fi
  #
  (( ${#3} < $1 || ${#3} > $2 )) && return 1
  return
}

parse_args(){
  local -n params
  local -n opts
  #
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
  params=()
  opts=()

  #
  local wait_opt_val=false
  local _prev_value
  #
  for value in "$values"; do
    if is_opt "$value"; then
      opts["$value"]=""
      _prev_value=$value
      #    
      wait_opt_val="true"
    else
      if [[ $wait_opt_val == "false" ]]; then
        params+=("$value")
        continue
      fi
      #
      opts["$_prev_value"]=$value
      wait_opt_val="false"
    fi
  done
}

#
if [[ "$0" == ${BASH_SOURCE[0]}]]; then
   parse_args "$@"
fi
