#!/bin/bash
# Exam Mode for Mac
#   sudo ./exam-mode.sh on      -> sites block + games/apps band (har 15 sec me)
#   sudo ./exam-mode.sh off     -> sab wapas normal
#   ./exam-mode.sh status
#
# Mac Shortcuts app se Focus "Exam" on/off hone par ye apne aap chalega (GUIDE.md dekh).

# ---- Ye lists apne hisaab se edit kar ----
BLOCK_SITES=(
  instagram.com www.instagram.com i.instagram.com
  facebook.com www.facebook.com m.facebook.com
  x.com twitter.com www.twitter.com
  snapchat.com www.snapchat.com
  reddit.com www.reddit.com old.reddit.com
  tiktok.com www.tiktok.com
  9gag.com www.9gag.com
  netflix.com www.netflix.com
  primevideo.com www.primevideo.com
  hotstar.com www.hotstar.com
)
# YouTube block nahi kiya kyunki lectures chahiye - Shorts userscript se hatenge.

BLOCK_APPS=(
  "Instagram" "Steam" "Epic Games Launcher" "Battle.net" "Minecraft"
  "League of Legends" "Roblox" "Discord" "Netflix" "WhatsApp"
)
# ------------------------------------------

HOSTS=/etc/hosts
FLAG=/Users/Shared/.exam_mode_on
TAG="# EXAM-MODE"

need_root() {
  if [ "$(id -u)" -ne 0 ]; then
    echo "sudo ke saath chala: sudo $0 $1"; exit 1
  fi
}

flush_dns() {
  dscacheutil -flushcache 2>/dev/null
  killall -HUP mDNSResponder 2>/dev/null
}

kill_apps() {
  for app in "${BLOCK_APPS[@]}"; do
    pkill -x "$app" 2>/dev/null && echo "$(date +%H:%M) band kiya: $app"
  done
}

case "$1" in
  on)
    need_root on
    sed -i '' "/$TAG/d" "$HOSTS"
    for s in "${BLOCK_SITES[@]}"; do
      echo "0.0.0.0 $s $TAG" >> "$HOSTS"
      echo ":: $s $TAG" >> "$HOSTS"
    done
    flush_dns
    touch "$FLAG"
    # Watcher: jab tak flag hai, distracting apps band karta rahega
    ( while [ -f "$FLAG" ]; do kill_apps; sleep 15; done ) >/dev/null 2>&1 &
    disown
    osascript -e 'display notification "Sab distractions band. Padhai shuru 📚" with title "Exam Mode ON"' 2>/dev/null
    echo "Exam Mode ON"
    ;;
  off)
    need_root off
    rm -f "$FLAG"
    sed -i '' "/$TAG/d" "$HOSTS"
    flush_dns
    osascript -e 'display notification "Break le le, deserve karta hai." with title "Exam Mode OFF"' 2>/dev/null
    echo "Exam Mode OFF"
    ;;
  status)
    if [ -f "$FLAG" ]; then echo "Exam Mode: ON"; else echo "Exam Mode: OFF"; fi
    ;;
  *)
    echo "Use: sudo $0 on | off | status"; exit 1
    ;;
esac
