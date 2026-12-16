#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_QEMU_VM_CREATE_6AN42TLQX4JP6YQH_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _QEMU_VM_CREATE_6AN42TLQX4JP6YQH_LOADED=1
#
set -euo pipefail

# Resolve path
SCRIPT_PATH="$(readlink -f "${BASH_SOURCE[0]}")"
PROJECT_ROOT="$(dirname -- "$(dirname -- "$SCRIPT_PATH")")"

# Imports
source "$PROJECT_ROOT/lib/str.sh"
source "$PROJECT_ROOT/lib/color.sh"
source "$PROJECT_ROOT/lib/message.sh"
source "$PROJECT_ROOT/lib/stylize.sh"
source "$PROJECT_ROOT/lib/args.sh"
source "$PROJECT_ROOT/lib/struct.sh"
source "$PROJECT_ROOT/lib/map.sh"
source "$PROJECT_ROOT/lib/type.sh"
source "$PROJECT_ROOT/lib/file.sh"
source "$PROJECT_ROOT/lib/array.sh"

# Structures definitions
# shellcheck disable=SC2034
readonly -a QEMU_VM_CREATE_IMG_STRUCT_DEF=(
  "$(new_attr_def file str)"
  "$(new_attr_def format str 0)"
  "$(new_attr_def size str)"
)

readonly -a QEMU_VM_IMG_FORMAT=(
  raw
  qcow2
  qcow
  vdi
  vmdk
)

# Create a virtual disk
qemu_vm_create_img() {
  local -A create_img_map=()
  #
  init_struct \
    -s QEMU_VM_CREATE_IMG_STRUCT_DEF \
    -m create_img_map \
    -g ask_attr_val -- "$@" || return 1
  #
  local file="${create_img_map['file']:-}"
  local format="${create_img_map['format']:-}"
  local size="${create_img_map['size']:-}"

  # Data validation
  local filepath
  if ! filepath="$(realpath "$file")"; then
    error -s qemu_vm_create_img "'$(stylize -bu -c violet "$file")' isn't a valid path."
    return 1
  elif file_exist "$file"; then
    error -s qemu_vm_create_img "'$(stylize -bu -c violet "$file")' already exists." >&2
    return 1
  elif ! array_contains "$format" "${QEMU_VM_IMG_FORMAT[@]}"; then
    error -s qemu_vm_create_img "'$format' isn't a valid format."
    return 1
  elif ! numfmt --from si "$size" &>/dev/null; then
    error -s qemu_vm_create_img "'$size' isn't a valid size format."
    return 1
  fi >&2
  #
  if ! qemu-img create -q -f "$format" "$filepath" "$size" &>/dev/null; then
    error -s qemu_vm_create_img "Failed to create the image." >&2
    return 2
  fi
  #
  info -s qemu_vm_create_img "Creating '$(stylize -b -c bright_green "$file")' image with '$(stylize -b -c bright_green "$size")' space and '$(stylize -b -c bright_green "$format")' format successfully.'"
}

qemu_vm_create() {
  local parsed
  parsed=$(getopt -n qemu_vm_create -o '+h' -l 'help' -- "$@") || return 1
  eval set -- "$parsed"
  #
  while true; do
    case "$1" in
      -h | --help)
        message -s qemu_vm_create "qemu-vm-mng help will displayed here" >&2
        return
        ;;
      --)
        shift
        break
        ;;
      *)
        error -s qemu_vm_create "'$1' isn't a valid option" >&2
        return 1
        ;;
    esac
  done
  #
  if [[ -z ${1:-} ]]; then
    error -s qemu_vm_create "Nothing to create. Please, specify it."
    return 1
  fi
  #
  local action="$1"
  shift
  #
  case "$action" in
    vm | virtual-machine)
      info -s qemu_vm_create "Creation of a virtuation machine in processing ..."
      ;;
    image)
      qemu_vm_create_img "$@" || return 1
      ;;
    *)
      error -s qemu_vm_create "Creation of '$(stylize -b -cblue "$action")' isn't supported. Use -h/--help for see the valid options." >&2
      return 1
      ;;
  esac
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then qemu_vm_create "$@"; fi
