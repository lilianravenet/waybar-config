#!/bin/bash

getBin() {
  local n=$1 bin=
  while (( n > 0 )); do
    bin=$((n % 2))$bin
    ((n /= 2))
  done
  printf '%s\n' "${bin:-0}"
}

build_binclock() {
  local current hour minute second
  current=$(date "+%H%M%S")
  hour=$((current/10000)) && ((current-=(hour*10000)))
  minute=$((current/100)) && ((current-=(minute*100)))
  second=$current

  declare -a cols
  local idx=0 element tens units string
  for element in $hour $minute $second; do
    tens=$(getBin $((element/10)))
    units=$(getBin $((element%10)))
    for string in "$tens" "$units"; do
      while [[ ${#string} -lt 4 ]]; do
        string="0$string"
      done
      string=${string//0/·}
      string=${string//1/▇}
      cols[idx]="$string"
      ((idx++))
    done
  done

  local r c line
  for (( r=0; r<4; r++ )); do
    line=""
    for (( c=0; c<6; c++ )); do
      line+="${cols[$c]:$r:1} "
      if (( c == 1 || c == 3 )); then
        line+="  "
      fi
    done
    out+=$'\n'" $line"
  done
  printf '%s' "$out"
}

timez=$(date +"%a %d/%m %H:%M")
tooltip=$(build_binclock)

jq -cn --arg text "$timez" --arg tooltip "$tooltip" '{text: $text, tooltip: $tooltip}'

