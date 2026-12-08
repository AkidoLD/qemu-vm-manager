# Provide colors many colors and style
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_COLOR_X3JAATMT5ODLA37D_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _COLOR_X3JAATMT5ODLA37D_LOADED=1

readonly -A COLORS=(
  [black]="30"
  [red]="31"
  [green]="32"
  [yellow]="33"
  [blue]="34"
  [magenta]="35"
  [cyan]="36"
  [white]="37"
  [default]="39"
  [bright_black]="90"
  [bright_red]="91"
  [bright_green]="92"
  [bright_yellow]="93"
  [bright_blue]="94"
  [bright_magenta]="95"
  [bright_cyan]="96"
  [bright_white]="97"
  [orange]="38;5;208"
  [dark_orange]="38;5;202"
  [gold]="38;5;214"
  [pink]="38;5;213"
  [hot_pink]="38;5;198"
  [purple]="38;5;93"
  [violet]="38;5;99"
  [indigo]="38;5;54"
  [navy]="38;5;18"
  [sky_blue]="38;5;117"
  [teal]="38;5;30"
  [turquoise]="38;5;44"
  [lime]="38;5;118"
  [olive]="38;5;100"
  [forest_green]="38;5;28"
  [brown]="38;5;130"
  [maroon]="38;5;88"
  [salmon]="38;5;210"
  [beige]="38;5;180"
  [gray]="38;5;244"
  [light_gray]="38;5;250"
  [dark_gray]="38;5;238"
)

readonly -A BACKGROUND=(
  [black]="40"
  [red]="41"
  [green]="42"
  [yellow]="43"
  [blue]="44"
  [magenta]="45"
  [cyan]="46"
  [white]="47"
  [default]="49"
  [bright_black]="100"
  [bright_red]="101"
  [bright_green]="102"
  [bright_yellow]="103"
  [bright_blue]="104"
  [bright_magenta]="105"
  [bright_cyan]="106"
  [bright_white]="107"
  [orange]="48;5;208"
  [dark_orange]="48;5;202"
  [gold]="48;5;214"
  [pink]="48;5;213"
  [hot_pink]="48;5;198"
  [purple]="48;5;93"
  [violet]="48;5;99"
  [indigo]="48;5;54"
  [navy]="48;5;18"
  [sky_blue]="48;5;117"
  [teal]="48;5;30"
  [turquoise]="48;5;44"
  [lime]="48;5;118"
  [olive]="48;5;100"
  [forest_green]="48;5;28"
  [brown]="48;5;130"
  [maroon]="48;5;88"
  [salmon]="48;5;210"
  [beige]="48;5;180"
  [gray]="48;5;244"
  [light_gray]="48;5;250"
  [dark_gray]="48;5;238"
)

# Get color ANSI code
color_to_ansi() {
  if (($# != 1)); then
    echo "color_to_ansi : only 1 argument accept. " >&2
    return 1
  elif [[ ! -v COLORS["$1"] ]]; then
    echo "color '$1' is not registed. Try with other color." >&2
    return 2
  fi
  #
  printf '%s' "${COLORS["$1"]}"
}

# Get background color ANSI code
bcolor_to_ansi() {
  if (($# != 1)); then
    echo "bcolor_to_ansi : only 1 argument accept. " >&2
    return 1
  elif [[ ! -v BACKGROUND["$1"] ]]; then
    echo "background '$1' is not registed. Try with other color." >&2
    return 2
  fi
  #
  printf '%s' "${BACKGROUND["$1"]}"
}
