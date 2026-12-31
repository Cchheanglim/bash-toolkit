#!/bin/bash
# Option 5: show the open ports of this computer

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Open Ports"

# -t = TCP, -u = UDP, -l = open ports only, -p = program, -n = show numbers
ss -tulpn

print_title "How to read this"
echo "Look at Local Address:Port. The number after the last : is the port."
echo "127.x.x.x or [::1]    only this computer can connect"
echo "0.0.0.0, [::] or *    other computers may connect"
echo "Another address       computers on that network may connect"
echo "No program name       the program belongs to another user"
