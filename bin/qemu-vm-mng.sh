#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_QEMU_VM_MNG_OOFNRJBKHEREP6CU_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _QEMU_VM_MNG_OOFNRJBKHEREP6CU_LOADED=1
# What this script can do ?
# - Create, delete, configure, launch and stop qemu vms
# - Show qemu vms
# - Show and edit qemu vm configuration
# - Set a defaut launched qemu vms

set -euo pipefail

# Resolve path
SCRIPT_PATH="$(readlink -f "${BASH_SOURCE[0]}")"
PROJECT_ROOT="$(dirname -- "$(dirname -- "$SCRIPT_PATH")")"

source "${PROJECT_ROOT}/config.sh"
source "${PROJECT_ROOT}/lib/args.sh"
source "${PROJECT_ROOT}/lib/message.sh"

qemu_create_vm() {
  :
}

qemu_create_vd() {
  :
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

qemu_vm_delete() {
  :
}

qemu_vm_list() {
  :
}

qemu_vm_edit() {
  :
}

qemu_vm_start() {
  :
}

qemu_vm_stop() {
  :
}

qemu_vm_status() {
  :
}

qemu_vm_mng() {
  check_arg_count -n qemu_vm_manager -gt 0 "$#" || return 1
  #
  local parsed
  parsed=$(getopt -n qemu_vm_manager -o '+hv' -l 'help,version' -- "$@") || return 1
  eval set -- "$parsed"
  #
  while true; do
    case $1 in
      --)
        shift
        ;;
      -v | --version)
        echo "Qemu VM Manager version ${QEMU_VM_MNG_VERSION}"
        return 0
        ;;
      -h | --help)
        echo "No help for you bra !!!"
        return 0
        ;;
      *)
        break
        ;;
    esac
  done
  if ((!$#)) || [[ -z "$1" ]]; then
    error -s qemu_vm_mng "No action to performe." >&2
    return 1
  fi
  #
  local action=$1
  shift
  #
  case "$action" in
    create)
      qemu_vm_create "$@"
      ;;
    delete)
      qemu_vm_delete "$@"
      ;;
    list)
      qemu_vm_list "$@"
      ;;
    edit)
      qemu_vm_edit "$@"
      ;;
    start)
      qemu_vm_start "$@"
      ;;
    stop)
      qemu_vm_stop "$@"
      ;;
    status)
      qemu_vm_status "$@"
      ;;
    *)
      error -s qemu_vm_mng "'$action' isn't a valid parameter." >&2
      return 1
      ;;
  esac
}

if [[ ${BASH_SOURCE[0]=="$0"} ]]; then qemu_vm_mng "$@"; fi
