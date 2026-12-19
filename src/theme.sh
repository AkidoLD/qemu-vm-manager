if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ../lib/style.sh
fi

# shellcheck disable=2034
declare THEME_MAP=''

# shellcheck disable=
readonly -A QEMU_DEFAULT_THEME=(
  [error]="$(style_str -b -c bright_red)"
  [info]="$(style_str -b -c bright_blue)"
  [warn]="$(style_str -b -c orange)"
  [link]="$(style_str -u -c violet)"
  [import]="$(style_str -b -c bright_yellow)"
  [primary]="$(style_str -b -c blue)"
  [second]="$(style_str -c gold)"
  [text]="$(style_str -c white)"
)

THEME_MAP=QEMU_DEFAULT_THEME
