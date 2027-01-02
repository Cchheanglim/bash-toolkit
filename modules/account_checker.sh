#!/bin/bash
# Option 9: show which accounts are powerful on this computer

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

# /etc/passwd has one account on each line, and ":" between the parts
# $1 = name, $3 = user ID, $7 = the shell that starts after login

print_title "Accounts with user ID 0"

# User ID 0 can do everything. Only root should have it
extra=$(awk -F: '$3==0 && $1!="root" {print $1}' /etc/passwd)

if [ -z "$extra" ]; then
    print_ok "Only root has user ID 0"
else
    echo "$extra" | while read -r name; do
        print_warning "$name has the same power as root"
    done
fi

print_title "Accounts that can open a terminal"

# nologin, false and sync are not real shells, so skip those accounts
awk -F: '$7 !~ /(nologin|false|sync)$/ {print $1 " uses " $7}' /etc/passwd

print_title "Accounts in the sudo group"

# Part 4 of the group line is the list of members
members=$(getent group sudo | cut -d: -f4)

if [ -z "$members" ]; then
    echo "Nobody"
else
    echo "$members"
fi

print_title "How to read this"
echo "You should know every name here, except root and accounts made by programs."
echo "A name you do not know may be an attacker who wants to come back."
