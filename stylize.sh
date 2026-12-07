#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_STYLIZE_6K3ZBLAFGZTUPAEW_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _STYLIZE_6K3ZBLAFGZTUPAEW_LOADED=1
#
# Provide tools to colorize your shell

. ./args.sh
. ./color.sh

readonly -A STYLE=(
  [bold]="1"
  [dim]="2"
  [italic]="3"
  [underline]="4"
  [blink]="5"
  [reverse]="7"
  [hidden]="8"
  [rod]="9"
  [overline]="53"
)

_stylize__usage() {
  cat <<EOF
Print a text with the specified style

usage: commande [OPTIONS] text
- ARGS
  - text : the text you want to stylize

- OPTIONS
  - -h | --help : display help
  - -c | --color : Set the text color
  - -f | --foreground : Set the text foreground
  - -b | --bold : set the text bold
  - -u | --underline : set the text underline
  - -r | --rod : set the text crossed
  - -i | --italic : set the text italic
EOF
}

stylize() {
  check_arg_count -n stylize -gt 0 "$#" || return 1
  #
  local parsed
  parsed=$(getopt -o "c:g:uibrh" -l "color:,background:,underline,italic,bold,rod,help" -n stylize -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local -A opts
  #
  local -a style_to_apply
  while true; do
    case $1 in
      -h | --help)
        _stylize__usage >&2
        return 0
        ;;
      -c | --color)
        [[ ! -v COLORS["$2"] ]] && echo "stylize : $2 is an invalid color." >&2 && return 1
        style_to_apply+=("${COLORS["$2"]}")
        shift 2
        ;;
      -g | --background)
        [[ ! -v BACKGROUND["$2"] ]] && echo "stylize : $2 is an invalid background." >&2 && return 1
        style_to_apply+=("${BACKGROUND["$2"]}")
        shift 2
        ;;
      -u | --underline)
        style_to_apply+=("${STYLE[underline]}")
        shift
        ;;
      -i | --italic)
        style_to_apply+=("${STYLE[italic]}")
        shift
        ;;
      -b | --bold)
        style_to_apply+=("${STYLE[bold]}")
        shift
        ;;
      -r | --rod)
        style_to_apply+=("${STYLE[rod]}")
        shift
        ;;
      --)
        shift
        break
        ;;
      *)
        echo "stylize : '$1' isn't a valid opts" >&2
        return 1
        ;;
    esac
    #
  done
  #
  check_arg_count -n stylize -eq 1 "$#" || return 1

  printf '%b' "\033[$(str_join -s ';' "${style_to_apply[@]}")m$1\033[0m"
}

#
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  stylize "$@"
fi
