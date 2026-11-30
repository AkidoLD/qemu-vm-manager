#!/usr/bin/env bash
#
# Provider helpers for string formating
#

str_slugify(){
  (( ${#@} != 1 )) && echo "str_slugify expect 1 argument.">&2 && return 1
  #
  printf '%s' "$1" \
    | iconv -f UTF-8 -t ASCII//TRANSLIT \
    | tr '[:upper:]' '[:lower:]' \
    | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
}

str_snake(){
  (( ${#@} != 1 )) && echo "str_snake expect 1 argument.">&2 && return 1
  
}
