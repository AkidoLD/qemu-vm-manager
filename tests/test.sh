# echo "${BASH_SOURCE[@]}"

test_function() {
  echo "${FUNCNAME[@]}"
  echo "${BASH_LINENO[@]}"
}
