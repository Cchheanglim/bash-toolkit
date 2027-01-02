#!/bin/bash
# Option 8: find out if important files changed since the last time

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

list=saved/fingerprints.txt

# sha256sum makes a fingerprint of a file. If the file changes, the fingerprint changes
# || means: if that fails (no file there), write "none" instead
make_fingerprints() {
    for file in /etc/passwd /etc/group /etc/crontab /etc/ssh/sshd_config \
        "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile" "$HOME/.ssh/authorized_keys"; do
        sha256sum "$file" 2>/dev/null || echo "none  $file"
    done
}

save_fingerprints() {
    # 700 = only you can open this folder
    mkdir -p -m 700 saved
    if echo "$now" > "$list"; then
        print_ok "Fingerprints saved in $list"
    else
        print_error "Could not save $list"
    fi
}

print_title "File Change Detector"
now=$(make_fingerprints)

if [ ! -f "$list" ]; then
    echo "There are no saved fingerprints yet, so there is nothing to compare."
    # The full scan (option 11) uses the word "look". Then we save nothing
    if [ "$1" = "look" ]; then
        echo "Use option 8 to save them."
    else
        save_fingerprints
    fi
    exit
fi

# grep -qxF: is this exact line in the saved list? It prints nothing, we only need yes or no
echo "$now" | while read -r hash file; do
    if grep -qxF "$hash  $file" "$list"; then
        print_ok "$file is the same"
    else
        print_warning "$file was changed, added or deleted"
    fi
done

# Stop here if nothing changed, or if this is the full scan
if [ "$now" = "$(cat "$list")" ] || [ "$1" = "look" ]; then
    exit
fi

printf "\nDid you make these changes? Type y to save the new fingerprints: "
read -r answer
if [ "$answer" = "y" ]; then
    save_fingerprints
else
    echo "Nothing was saved. You will see the warning again next time."
fi
