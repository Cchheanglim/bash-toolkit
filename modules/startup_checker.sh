#!/bin/bash
# Option 10: show what starts by itself, and warn if it comes from /tmp

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Services that start with the computer"
systemctl list-unit-files --type=service --state=enabled --no-legend | awk '{print $1}'

print_title "Cron jobs (programs that run at a set time)"

# crontab -l = your own jobs. The other files are jobs of the system
# grep: a job starts with a number, * or @. This skips comments and settings
jobs=$( (crontab -l; cat /etc/crontab /etc/cron.d/*) 2>/dev/null | grep '^ *[0-9*@]')

if [ -z "$jobs" ]; then
    echo "None found"
else
    echo "$jobs"
fi

print_title "Programs that start with the desktop"
ls /etc/xdg/autostart "$HOME/.config/autostart" 2>/dev/null

print_title "Anything from /tmp?"

# Everyone can write in /tmp, so a normal program does not start from there
# In service and desktop files, the line with the program starts with "Exec"
# The .wants folders hold the services that are turned on
found=$(
    grep '^Exec.*/tmp/' /etc/systemd/system/*.wants/*.service \
        "$HOME"/.config/systemd/user/*.wants/*.service \
        /etc/xdg/autostart/*.desktop "$HOME"/.config/autostart/*.desktop 2>/dev/null
    echo "$jobs" | grep '/tmp/'
)

if [ -z "$found" ]; then
    print_ok "Nothing starts from /tmp"
else
    echo "$found" | while read -r line; do
        print_warning "$line"
    done
fi
