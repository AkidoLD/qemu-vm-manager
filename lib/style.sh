#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_STYLIZE_6K3ZBLAFGZTUPAEW_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _STYLIZE_6K3ZBLAFGZTUPAEW_LOADED=1
#
# Provide tools to colorize your shell

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./color.sh
  source ./str.sh
fi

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

readonly ESC_CHAR='\033'
readonly SET_STL="${ESC_CHAR}["
readonly RESET_STL="${ESC_CHAR}[0m"

#
style_str() {
  local parsed
  parsed=$(getopt -o "c:g:uibrh" -l "color:,background:,underline,italic,bold,rod,help" -n style_str -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local -a style_to_apply
  local color=''
  while true; do
    case $1 in
      -h | --help)
        echo "No implemented" >&2
        return 1
        ;;
      -c | --color)
        color="$2"
        shift 2
        ;;
      -g | --background)
        [[ ! -v BACKGROUND["$2"] ]] && echo "style_str : $2 is an invalid background." >&2 && return 1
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
        echo "style_str : '$1' isn't a valid opts" >&2
        return 1
        ;;
    esac
    #
  done
  #
  if (($#)) && [[ -z "$color" ]]; then
    color="$1"
    shift
  fi
  #
  if (($# > 1)); then
    echo "style_str : only on message is allowed."
    return 1
  elif [[ ! -v COLORS["$color"] ]]; then
    echo "style_str : $color is an invalid color." >&2
    return 1
  fi >&2
  #
  [[ -n "$color" ]] && style_to_apply+=("$(get_color "$color")")
  #
  printf '%s' "$SET_STL$(str_join -s ';' "${style_to_apply[@]}")m"
}

#
stylize() {
  local parsed
  parsed=$(getopt -o "c:g:uibrh" -l "color:,background:,underline,italic,bold,rod,help" -n stylize -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local -a unsused_args
  while true; do
    case "$1" in
      -h | --help)
        _stylize__usage >&2
        return 0
        ;;
      --)
        shift
        break
        ;;
      *)
        unsused_args+=("$1")
        shift
        ;;
    esac
    #
  done
  #
  if (($# == 0)); then
    echo "stylize : No message passed"
    return 1
  elif (($# > 1)); then
    echo "stylize : only on message is allowed."
    return 1
  fi >&2
  #
  printf '%b' "$(style_str "${unsused_args[@]}")$1\033[0m"
}

# Allow to stylize a string by parsing a format string
#
# USAGE:
# print_stl OPTION...  FORMAT VALUES...
# Format : "%{style:format}"
#
# OPTION:
# -t : set the theme map of the commande. You can also set THEME_MAP variable to set it
#
print_stl() {
  if ((!$#)); then
    stylize -b -c red "[ print_stl ]"
    echo " : No argument passed."
    return 1
  fi >&2
  #
  local parsed
  parsed="$(getopt -n print_stl -o 't:' -l 'theme:' -- "$@")" || return 1
  eval set -- "$parsed"
  #
  local theme_name
  while true; do
    case "$1" in
      -t | --theme)
        theme_name="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        echo -e "$(style_str -b -c bright_red)[ print_stl ] : '$1' isn't a valid option" >&2
        return 1
        ;;
    esac
  done
  #
  local format=''
  #
  [[ -n "${THEME_MAP:-}" ]] && theme_name="$THEME_MAP"
  if (($#)); then format="$1" && shift; fi
  #
  if [[ -z "${theme_name:-}" ]]; then
    echo "[ print_stl ] : no theme map found."
    return 1
  elif [[ ! "$(declare -p "$theme_name")" =~ ^declare\ -[[:alpha:]]*A ]]; then
    echo "[ print_stl ] : a theme map must be a map."
    return 1
  fi >&2
  #
  local -n theme_ref="$theme_name"
  #
  local -a founded=()
  mapfile -t founded < <(grep -oE '%\{[^}]*\}' <<<"$format")
  #
  local -A format_matching=()
  #
  for f in "${founded[@]}"; do
    if ! [[ "$f" =~ ^%\{([[:alnum:]-]+):?([^[:space:]\}]*)\}$ ]]; then
      echo -e "$(style_str -b -c bright_red)[ print_stl ]$RESET_STL : '$f' isn't a valid format" >&2
      return 1
    fi
    #
    local style="${BASH_REMATCH[1]:-}"
    local pf="${BASH_REMATCH[2]:-s}"
    #
    if [[ ! -v theme_ref["$style"] ]]; then
      echo -e "$(style_str -b -c bright_red)[ print_stl ]$RESET_STL : style '$style' isn't defined." >&2
      return 1
    fi
    #
    [[ -v format_matching["$f"] ]] && continue
    #
    format_matching["$f"]="${theme_ref["$style"]}%${pf}${RESET_STL}"
  done
  #
  local sed_cmd=''
  local esc_fmt
  for fm in "${!format_matching[@]}"; do
    esc_fmt="$(str_escape "${format_matching["$fm"]}")"
    sed_cmd+="s/$fm/${esc_fmt}/g;"
  done
  #
  local stl_format
  stl_format="$(sed -e ''"$sed_cmd"'' <<<"$format")"

  # shellcheck disable=2059
  printf -- "$stl_format" "$@" || return 1
}

#
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  declare -A theme=(
    [error]="$(style_str -c red -bu)"
    [info]="$(style_str -c bright_blue)"
    [warn]="$(style_str -c orange)"
    [primary]="$(style_str -c pink)"
  )
  #
  declare THEME_MAP=theme
  print_stl "$@"
fi
