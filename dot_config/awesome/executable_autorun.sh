#!/usr/bin/env bash

# Set up monitors
if xrandr -q | grep -q "HDMI-1-0 connected"; then
  xrandr --output eDP-1 --primary --auto --right-of HDMI-1-0 --rotate normal \
    --output HDMI-1-0 --auto --rotate normal
else
  xrandr --output eDP-1 --primary --auto --rotate normal
fi

run() {
  if ! pgrep -f --quiet "$1"; then
    exec "$@" &
  fi
}

# Set the compose key to right alt
setxkbmap -option compose:ralt &

# Fix java applications misbehaving
wmname LG3D &

# Start and fork snixembed
pgrep --quiet -f snixembed || snixembed --fork

# Start picom
pgrep --quiet -f "picom -b" || picom -b

# Start polkit-gnome
run /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1

# Start pcmanfm daemon
run pcmanfm -d

# Start emote
run emote

# Start unclutter
pgrep --quiet -f "unclutter -b" || unclutter -b

# Start clipcat
run "clipcatd --replace"

# Start gammastep
pgrep --quiet -f "gammastep" || exec gammastep &

# Start nm-applet
run nm-applet

# Start the arch-update tray icon
pgrep --quiet -f "arch-update-tray" || sleep 3 && exec arch-update --tray &
