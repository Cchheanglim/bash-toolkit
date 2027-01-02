#!/bin/bash
# Option 1: basic facts about this computer

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "System Information"

echo "User:       $(whoami)"

ip=$(hostname -I)
if [ -z "$ip" ]; then
    print_warning "No IP address. Is the network connected?"
else
    echo "IP address: $ip"
fi

# Line 2 of df is the main disk. $3 = used, $2 = total size, $5 = percent used
echo "Disk used:  $(df -h / | awk 'NR==2 {print $3 " of " $2 " (" $5 ")"}')"

print_title "5 busiest programs"

# head -6 = 1 header line + 5 programs. cut keeps long lines short
ps aux --sort=-%cpu | head -6 | cut -c1-100
