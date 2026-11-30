#!/bin/bash
# Exam Mode - Mac installer
# Terminal me chala:
#   curl -fsSL https://veejeetsingh.github.io/exam-mode/mac/install.sh | sudo bash
set -e

if [ "$(id -u)" -ne 0 ]; then echo "sudo ke saath chala."; exit 1; fi
OWNER="${SUDO_USER:-$(stat -f %Su /dev/console)}"
BASE="https://veejeetsingh.github.io/exam-mode/mac"

echo "→ exam-mode script install kar raha hoon..."
mkdir -p /usr/local/bin /usr/local/etc
curl -fsSL "$BASE/exam-mode.sh" -o /usr/local/bin/exam-mode
chown root:wheel /usr/local/bin/exam-mode
chmod 755 /usr/local/bin/exam-mode
echo "OWNER=\"$OWNER\"" > /usr/local/etc/exam-mode.conf
chmod 644 /usr/local/etc/exam-mode.conf

echo "→ background checker (har 20 sec) laga raha hoon..."
PLIST=/Library/LaunchDaemons/com.exammode.sync.plist
cat > "$PLIST" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>com.exammode.sync</string>
  <key>ProgramArguments</key>
  <array><string>/usr/local/bin/exam-mode</string><string>sync</string></array>
  <key>StartInterval</key><integer>20</integer>
  <key>RunAtLoad</key><true/>
</dict>
</plist>
EOF
chown root:wheel "$PLIST"; chmod 644 "$PLIST"
launchctl bootout system "$PLIST" 2>/dev/null || true
launchctl bootstrap system "$PLIST"

echo "→ Terminal se on/off bina password ke chale, iske liye sudo rule..."
echo "$OWNER ALL=(root) NOPASSWD: /usr/local/bin/exam-mode" > /etc/sudoers.d/exammode
chmod 440 /etc/sudoers.d/exammode

echo ""
echo "✅ Ho gaya. Ab iPhone se Exam Mode ON karo, 20 sec me Mac pe bhi block lag jayega."
echo "   Check:  exam-mode status"
echo "   Manual: sudo exam-mode on  /  sudo exam-mode off"
echo "   Hatana: sudo launchctl bootout system $PLIST"
