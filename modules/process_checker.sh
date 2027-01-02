#!/bin/bash
# Option 3: find programs that look suspicious. It only shows them, it never stops them

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Programs using more than 50% CPU"

# In ps aux: $1 = user, $2 = PID, $3 = CPU, $11 = command. NR>1 skips the header line
busy=$(ps aux | awk 'NR>1 && $3>50 {print $1, $2, $3, $11}')

if [ -z "$busy" ]; then
    print_ok "None found"
else
    echo "$busy" | while read -r user pid cpu program; do
        print_warning "$program uses $cpu% CPU (user $user, PID $pid)"
    done
fi

print_title "Programs running from /tmp"

# Everyone can write in /tmp, so attackers like to put programs there
temp=$(ps aux | awk '$11 ~ "^/tmp/" {print $1, $2, $11}')

if [ -z "$temp" ]; then
    print_ok "None found"
else
    echo "$temp" | while read -r user pid program; do
        print_warning "$program is running (user $user, PID $pid)"
    done
fi
