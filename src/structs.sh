if [[ "${BASH_SOURCE[0]}" = "$0" ]]; then
  source ../lib/struct.sh
fi

# shellcheck disable=SC2034
readonly -a QEMU_CREATE_IMG_STRUCT=(
  "$(new_attr_def file str)"
  "$(new_attr_def format str 0)"
  "$(new_attr_def size str)"
)
