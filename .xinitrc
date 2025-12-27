#!/bin/sh

export XCURSOR_SIZE=36
export NO_HARDWARE_CURSOR=1
export QT_QPA_PLATFORMTHEME=qt5ct
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export QT_STYLE_OVERRIDE=kvantum

[ -f ~/.Xresources ] && xrdb -merge ~/.Xresources

setxkbmap -layout us,ru -option grp:win_space_toggle

xset s off
xset -dpms
xset s noblank

numlockx on

xautolock -time 10 -locker "betterlockscreen -l dim" -detectsleep &

exec bspwm
