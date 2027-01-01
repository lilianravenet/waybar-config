#!/bin/bash

# power dir
directory="/sys/class/power_supply"
path="$directory"

# find battery subdir
for i in $directory/*; do
    if [ -f "$i/type" ] && [ "$(cat "$i/type")" = "Battery" ]; then
        path="$i"
        break
    fi
done

# check battery presence
if [ ! -f "$path/capacity" ]; then
    echo '{"text":"?","tooltip":"No battery found"}'
    exit 1
fi

# plain text results
level=$(cat "$path/capacity")
status=$(cat "$path/status")
power_profile=$(tuned-adm active | awk '{print $NF}')
#power_profile=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)

# battery glyph index approximation
glyph=("" "" "" "" "")
index=$(( ($level + 12) / 25 ))

# restrict output
[ $index -gt 4 ] && index=4

# json output
printf '{"text":"%s  %d%%","tooltip":"%s"}\n' "${glyph[$index]}" "$level" "$status, $power_profile"
