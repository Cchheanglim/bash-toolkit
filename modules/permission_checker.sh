#!/bin/bash
# Option 4: find files in the home folder that everyone can change (777)

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Risky Permissions"
echo "Looking for 777 files in $HOME ..."

# 2>/dev/null hides errors about folders we cannot open
files=$(find "$HOME" -type f -perm 777 -exec ls -l {} \; 2>/dev/null)

if [ -z "$files" ]; then
    print_ok "No 777 files found"
    exit
fi

echo "$files"
print_warning "Everyone on this computer can read, change and run these files"

# The full scan (option 11) only looks, so it stops here
if [ "$1" = "look" ]; then
    exit
fi

print_title "Fix them"
echo "755 means only the owner can change the file."
echo "Type y to change a file to 755. Type n, or press Enter, to skip it."

# -ok asks before every file
find "$HOME" -type f -perm 777 -ok chmod 755 {} \;

print_ok "Done. Files you skipped were not changed"
