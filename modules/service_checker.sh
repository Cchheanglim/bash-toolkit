#!/bin/bash
# Option 6: check if three common services are running

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Service Checker"

for name in apache2 ssh vsftpd; do
    # We only need the exit code, so hide the text
    service "$name" status > /dev/null 2>&1

    # $? is the exit code of the last command
    case $? in
        0) print_ok "$name is active" ;;
        3) print_warning "$name is inactive" ;;
        4) print_warning "$name is not installed" ;;
        *) print_error "Could not check $name" ;;
    esac
done
