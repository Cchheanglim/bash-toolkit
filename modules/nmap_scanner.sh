#!/bin/bash
# Option 7: scan this computer with Nmap

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

print_title "Nmap Scan"

# command -v finds a program. It fails if the program is not installed
if ! command -v nmap > /dev/null; then
    print_error "Nmap is not installed"
    echo "To install it, run: sudo apt install nmap"
    exit 1
fi

echo "Scanning this computer (127.0.0.1). Please wait..."

# The address is fixed, so nobody can scan another computer with this tool
if ! nmap -sV 127.0.0.1; then
    print_error "The scan did not work"
    exit 1
fi

print_title "How to read this"
echo "-sV asks each open port which program and version it is."
echo "Option 5 asks Linux for its list of open ports, TCP and UDP."
echo "Nmap knocks on the ports instead, like a visitor from the network."
echo "It tries only the 1000 most common TCP ports, so it can show fewer ports."
