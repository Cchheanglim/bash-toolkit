#!/bin/bash
# Option 2: find IP addresses with many failed SSH logins

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

limit=5    # this many failed logins, or more, is suspicious

print_title "Failed Logins"
if [ "$1" = "look" ]; then
    choice=1    # the full scan (option 11) asks nothing and reads the real log
else
    echo "1) Real log (/var/log/auth.log)"
    echo "2) Fake log for the demo (samples/auth_demo.log)"
    printf "Choose a log: "
    read -r choice
fi

case "$choice" in
    1) log=/var/log/auth.log ;;
    2) log=samples/auth_demo.log ;;
    *) print_error "Please type 1 or 2"; exit 1 ;;
esac

if [ ! -f "$log" ]; then
    print_error "The file $log does not exist"
    exit 1
fi

if [ ! -r "$log" ]; then
    print_error "You are not allowed to read $log"
    exit 1
fi

# grep: keep failed logins from sshd, not from sudo (-a = always read the file as text)
# awk:  $(NF-3) is the 4th word from the end of the line, the IP address
# sort and uniq -c: count each IP address, highest first
# shortcut: counts lines, too low if the log says "message repeated 2 times". Fix if Kali does this
results=$(grep -a 'sshd.*]: .*Failed password' "$log" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn)

if [ -z "$results" ]; then
    print_ok "No failed logins found"
    exit
fi

echo "$results" | while read -r count ip; do
    if [ "$count" -ge "$limit" ]; then
        print_warning "$ip failed $count times. This is suspicious"
    else
        print_ok "$ip failed $count times. This is below the limit of $limit"
    fi
done
