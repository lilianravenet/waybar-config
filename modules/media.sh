#!/bin/bash

# Check for active player
if ! playerctl status &>/dev/null; then
    exit 0
fi

title=$(playerctl metadata --format '{{markup_escape(title)}}')
time=$(playerctl metadata --format '{{duration(position)}}/{{duration(mpris:length)}}')

printf '%s <span foreground="#6e738d">%s</span>\n' "$title" "$time"

#playerctl metadata --format '{{markup_escape(title)}} {{duration(position)}}/{{duration(mpris:length)}}'
