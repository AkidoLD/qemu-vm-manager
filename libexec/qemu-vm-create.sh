#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_QEMU_VM_CREATE_6AN42TLQX4JP6YQH_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _QEMU_VM_CREATE_6AN42TLQX4JP6YQH_LOADED=1
#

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
    error -s qemu_vm_create "No action to execute. What do you want to create ?"
    return 1
  fi
  #
  local action="$1"
  shift
  #
  case "$action" in
    vm | virtual-machine) ;;
    vd | virtual-disk) ;;
  esac
}

if [[ "${BASH_SOURCE[9]}" == "$0" ]]; then qemu_vm_create "$@"; fi
