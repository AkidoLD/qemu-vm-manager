#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_ADD_IMPORT_GUARD_2KAWMFXYP5BM43VQ_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _ADD_IMPORT_GUARD_2KAWMFXYP5BM43VQ_LOADED=1
#
# Perform the insertion of a import guard if not set
set -euo pipefail

SCRIPT_PATH="$(readlink -f "${BASH_SOURCE[0]}")"
PROJECT_ROOT="$(dirname -- "$(dirname -- "$SCRIPT_PATH")")"

source "${PROJECT_ROOT}/lib/str.sh"
source "${PROJECT_ROOT}/lib/args.sh"
source "${PROJECT_ROOT}/lib/file.sh"
source "${PROJECT_ROOT}/lib/style.sh"
source "${PROJECT_ROOT}/lib/color.sh"

# shellcheck disable=2034
readonly -A ADD_IMPORT_GUARD_THEME=(
  [link]="$(style_str -u -c violet)"
  [info]="$(style_str -u blue)"
  [important]="$(style_str -b yellow)"
)
#
declare THEME_MAP=ADD_IMPORT_GUARD_THEME

readonly GUARD_NAME_RGEX='[[:alnum:]_]+LOADED'

#
generate_guard_name() {
  check_arg_count -n generate_guard_name -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "generate_guard_name : 'filename' can't be empty" >&2 && return 2
  #
  str_join -s _ \
    "_$(str_constant_case "$1")" \
    "$(head -c 10 /dev/urandom | base32)" \
    "LOADED"
}

build_guard_script() {
  check_arg_count -n build_guard_script -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "build_guard_script : guard_name is empty." >&2 && return 1
  #
  cat <<EOF
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "\${${1}:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly ${1}=1
EOF
}

recover_guards() {
  check_arg_count -n recover_guards -eq 1 "$#" || return 1
  #
  if ! file_exist "$1"; then
    echo "recover_guards : file '$1' doesn't exist" >&2
    return 1
  fi
  #
  sed -nE 's/^[[:space:]]*\[\[ -n "\$\{('"$GUARD_NAME_RGEX"'):-\}" \]\].*$/\1/p' "$1"
}

is_guard_name() {
  check_arg_count -n is_guard_name -eq 1 "$#" || return 1
  <<<"$1" grep -qE "$GUARD_NAME_RGEX"
}

is_script() {
  check_arg_count -n is_script -eq 1 "$#" && [[ "$1" == *.sh ]]
}

is_shibang() {
  check_arg_count -eq 1 $# || return 1
  #
  local regex='^#![[:space:]]*/usr/bin/env[[:space:]]+[[:alnum:]_-]+[[:space:]]*$'
  [[ "$1" =~ $regex ]]
}

remove_guards() {
  check_arg_count -n remove_import_guard -gt 1 -m "not enought args\n.\tSyntaxe :\n\tremove_guards 'file_path' [guard, ...]" "$#" || return 1
  #
  if ! file_exist "$1"; then
    echo "remove_guards : path '$1' doesn't exist." >&2
    return 1
  elif [[ ! -f "$1" ]]; then
    echo "remove_guards : path '$1' isnt a file" >&2
    return 1
  fi
  #
  local path=$1
  shift
  #
  local -A lines_to_deletes
  #
  local guard
  for guard in "$@"; do
    if ! is_guard_name "$guard"; then
      echo "remove_guards : '$guard' isn't a valid guard name." >&2
      continue
    fi
    #
    local guard_script
    guard_script=$(build_guard_script "$guard") || return 1
    #
    local -a lines
    local line
    # Escape regex characters
    while read -r line; do
      lines+=("$(printf '%s'"$line" | sed -e 's/[]\/$*.^[]/\\&/g')")
    done <<<"$guard_script"

    # Find every lines to delete
    for line in "${lines[@]}"; do
      local n
      while read -r n; do
        lines_to_deletes["$n"]=""
      done <<<"$(grep -n "^[[:space:]]*$line" "$path" | cut -d: -f1)"
    done
  done
  #
  local sed_cmd
  for line in "${!lines_to_deletes[@]}"; do
    sed_cmd+=";${line}d"
  done
  #
  sed -i "$sed_cmd" "$path"
}

gen_tmp_filename() {
  check_arg_count -n gen_tmp_filename -eq 1 "$#" || return 1
  #
  [[ -z "$1" ]] && echo "gen_tmp_filename : filename must not empty" >&2 && return 1
  #
  printf '%s' "$1" "$1_$(head -c6 /dev/urandom | base32 | tr \[:upper:\] \[:lower:\]).tmp"
}

insert_import_guard() {
  check_arg_count -n insert_import_guard -eq 1 "$#" || return 1
  #
  if ! file_exist "$1"; then
    echo "insert_import_guard : '$1' doesn't exists."
    return 1
  fi
  #
  local filename
  filename=$(get_file_name "$1")
  #
  local guard_name
  guard_name=$(generate_guard_name "$filename")
  #
  local guard_script
  guard_script=$(build_guard_script "$guard_name")
  #
  local tmp_filename
  tmp_filename=$(gen_tmp_filename "$filename") || return 1
  #
  if is_shibang "$(head -n1 "$1")"; then
    head -n1 "$1"
    printf '%s\n' "$guard_script"
    tail -n+2 "$1"
  else
    printf '%s\n' "$guard_script"
    cat "$1"
  fi >"$tmp_filename" || return 1
  #
  mv "$tmp_filename" "$1"
  chmod +x "$1"
}

add_import_guard() {
  check_arg_count -n add_import_guard -m "No arguments passed." -gt 0 "$#" || return 1
  #
  local parsed
  parsed="$(getopt -n add_import_guard -o "o" -l "override" -- "$@")" || return 1
  #
  eval set -- "$parsed"
  #
  local override=0
  #
  while true; do
    case $1 in
      -o | --override)
        override=1
        shift
        ;;
      --)
        shift
        break
        ;;
      *)
        echo "add_import_guard : '$1' is an invalid argument." >&2
        return 1
        ;;
    esac
  done
  #
  check_arg_count -n add_import_guard -m "No file passed" -gt 0 "$#" || return 1
  #
  local -a already_guarded=()
  #
  for file in "$@"; do
    local path
    path=$(realpath "$file")
    #
    if ! file_exist "$path"; then
      echo "add_import_guard : file '$(stylize -bu -c yellow "$path")' doesn't exist." >&2
      continue
    elif [[ ! -f "$path" ]]; then
      echo "add_import_guard : '$(stylize -bu -c yellow "$path")' isn't a file." >&2
      continue
    elif ! is_script "$path"; then
      echo "add_import_guard : '$(stylize -bu -c yellow "$path")' isn't a script file." >&2
      continue
    fi
    #
    local guards
    # Retrieve existants guards of the file
    guards=$(recover_guards "$path") || return 1
    #
    local -a guards_list=()
    mapfile -t guards_list < <(printf '%s' "$guards")
    #
    if ((${#guards_list[@]})); then
      if ((override)); then
        remove_guards "$path" "${guards_list[@]}" || return 1
      else
        already_guarded+=("$path")
        continue
      fi
    fi
    #
    if ! insert_import_guard "$path"; then
      echo "add_import_guard : failed to add import-guard to '$(stylize -bu -c yellow "$path")'  " >&2
      continue
    fi
  done
  (("${#already_guarded[@]}")) &&
    {
      print_stl 'The following files already have an %{important}\n' "$(stylize -b -c yellow import-guard) :"
      for file in "${already_guarded[@]}"; do
        print_stl -- '- %{link}\n' "$file"
      done
      print_stl -- "Use %{info} for replace them.\n" '-o or --override'
    } >&2
  #
  return 0
}

#
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  add_import_guard "$@"
fi
