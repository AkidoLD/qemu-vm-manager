#!/usr/bin/env bash
# 
# Provide tools to colorize your shell

[[ -n ${_SHCL_LOADED:-} ]] && return
_SHCL_LOADED=1

. ./parse-param.sh

readonly -A COLORS=(
  [black]=""
  [red]=""
  [blue]=""
  [green]=""
  [default]=""
)

_shcl::usage(){
  cat <<EOF
  Print a message with a specified color
  usage: commande <color> message <-option>
  - color : The color you want for your message.
  - message : The message
  - option :
    - -b or --bold for bolded text
    - -u or --underline for underline your text
EOF
}

parse_params "$@"

if (( "#params" < 1 || "#params" > 2 )); then
  echo "Invalid params number">&2
  exit 1
fi

if (( "#params" == 1 )); then
  color="black"
  msg=$1
elif (( "#params" == 2 )); then
  color=$1
  msg=$2
if

declare color=
declare msg

