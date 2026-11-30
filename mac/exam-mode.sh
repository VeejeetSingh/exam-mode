#!/bin/bash
# Exam Mode for Mac
#
# Switch = iCloud Drive/Shortcuts/exam.txt  (ON ya OFF likha hota hai)
# iPhone ka "Exam Mode" shortcut is file ko badalta hai; ye script har 20 sec
# me file padhke Mac pe blocking lagati/hatati hai (install.sh ye setup karta hai).
#
#   sudo exam-mode on       -> file ON + abhi block
#   sudo exam-mode off      -> file OFF + abhi unblock
#   sudo exam-mode sync     -> file padh ke wahi lagao (launchd isse chalata hai)
#   exam-mode status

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
TAG="# EXAM-MODE"
CONF=/usr/local/etc/exam-mode.conf
LOG=/var/log/exam-mode.log

# install.sh yahan OWNER (tera Mac username) likhta hai
OWNER=""
[ -f "$CONF" ] && . "$CONF"
[ -z "$OWNER" ] && OWNER="${SUDO_USER:-$(stat -f %Su /dev/console)}"
OWNER_HOME=$(dscl . -read "/Users/$OWNER" NFSHomeDirectory 2>/dev/null | awk '{print $2}')
FLAG="$OWNER_HOME/Library/Mobile Documents/iCloud~is~workflow~my~workflows/Documents/exam.txt"

need_root() {
  if [ "$(id -u)" -ne 0 ]; then echo "sudo ke saath chala: sudo exam-mode $1"; exit 1; fi
}

notify() {
  local uid; uid=$(id -u "$OWNER" 2>/dev/null) || return
  launchctl asuser "$uid" sudo -u "$OWNER" osascript -e "display notification \"$2\" with title \"$1\"" 2>/dev/null
}

is_blocked() { grep -q "$TAG" "$HOSTS"; }

flag_on() {
  [ -f "$FLAG" ] || return 1
  tr -d '[:space:]' < "$FLAG" | tr '[:lower:]' '[:upper:]' | grep -q "^ON"
}

write_flag() {
  mkdir -p "$(dirname "$FLAG")"
  printf '%s' "$1" > "$FLAG"
  chown "$OWNER" "$FLAG" 2>/dev/null
}

flush_dns() { dscacheutil -flushcache 2>/dev/null; killall -HUP mDNSResponder 2>/dev/null; }

block() {
  sed -i '' "/$TAG/d" "$HOSTS"
  for s in "${BLOCK_SITES[@]}"; do
    echo "0.0.0.0 $s $TAG" >> "$HOSTS"
    echo ":: $s $TAG" >> "$HOSTS"
  done
  flush_dns
  notify "Exam Mode ON" "Sab distractions band. Padhai shuru."
  echo "$(date '+%F %T') ON" >> "$LOG"
}

unblock() {
  sed -i '' "/$TAG/d" "$HOSTS"
  flush_dns
  notify "Exam Mode OFF" "Break le le, deserve karta hai."
  echo "$(date '+%F %T') OFF" >> "$LOG"
}

kill_apps() {
  for app in "${BLOCK_APPS[@]}"; do pkill -x "$app" 2>/dev/null; done
}

case "$1" in
  on)   need_root on;   write_flag ON;  is_blocked || block; kill_apps; echo "Exam Mode ON" ;;
  off)  need_root off;  write_flag OFF; is_blocked && unblock; echo "Exam Mode OFF" ;;
  sync)
    need_root sync
    if [ ! -r "$FLAG" ] && [ -e "$FLAG" ]; then
      echo "$(date '+%F %T') exam.txt padh nahi paya (permission)" >> "$LOG"; exit 0
    fi
    if flag_on; then
      is_blocked || block
      kill_apps
    else
      is_blocked && unblock
    fi
    ;;
  status)
    if flag_on; then echo "Switch (exam.txt): ON"; else echo "Switch (exam.txt): OFF"; fi
    if is_blocked; then echo "Mac blocking: lagi hui hai"; else echo "Mac blocking: nahi"; fi
    echo "File: $FLAG"
    ;;
  *) echo "Use: sudo exam-mode on | off | sync | status"; exit 1 ;;
esac
