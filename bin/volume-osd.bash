#! /bin/bash

# Change the volume with amixer and show the new level on screen.
# Usage: volume-osd.bash 1db+|1db-|toggle

# On bean PCM is only a software volume without mute, Master is the hardware.
case $(uname -n) in
	bean*) control=Master ;;
	*)     control=PCM ;;
esac

amixer -q -c 0 set "$control" "$1"

# Mono controls have a "Mono:" line instead of "Front Left:".
state=$(amixer -c 0 get "$control" | grep -m1 '\[[0-9]*%\]')
level=$(sed 's/.*\[\([0-9]*\)%\].*/\1/' <<<"$state")
muted=
[[ $state == *'[off]'* ]] && muted=' (tyst)'

# xosd's own bar spans the whole X screen (all monitors), so draw the
# bar as text and center it on the secondary (non-primary) monitor instead,
# or on the primary one if it is the only monitor.
width=40
filled=$(( level * width / 100 ))
bar=$(printf '%*s' "$filled" '' | tr ' ' '#')$(printf '%*s' $(( width - filled )) '' | tr ' ' '.')

read -r mon_w mon_x < <(xrandr --listmonitors |
	sed -n 's/.* +[^* ][^ ]* \([0-9]*\)\/[0-9]*x[0-9]*\/[0-9]*+\([0-9]*\)+.*/\1 \2/p')
if [[ -z $mon_w ]]; then
	read -r mon_w mon_x < <(xrandr --listmonitors |
		sed -n 's/.* +\*[^ ]* \([0-9]*\)\/[0-9]*x[0-9]*\/[0-9]*+\([0-9]*\)+.*/\1 \2/p')
fi
font='-adobe-courier-bold-r-normal--40-*-75-75-m-240-iso8859-1'
charw=24
indent=$(( ${mon_x:-0} + (${mon_w:-1920} - width * charw) / 2 ))

# Remove the previous indicator so repeated key presses don't stack up.
pkill -u "$USER" -f '^osd_cat .*--font=-adobe-courier-bold-r-normal--40' 2>/dev/null

printf 'Volym %d%%%s\n%s\n' "$level" "$muted" "$bar" |
	osd_cat --lines=2 --pos=bottom --align=left --indent="$indent" \
		--offset=80 --delay=1 \
		--font="$font" \
		--colour='#206020' --outline=2 --outlinecolour='#d0ffe0' &
