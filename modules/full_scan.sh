#!/bin/bash
# Option 11: run all the other checks and save the result in a file

# Go to the toolkit folder, so it works from the menu and alone
cd "$(dirname "$0")/.." || exit 1
source lib/ui.sh

# 700 = only you can open this folder
mkdir -p -m 700 saved
report="saved/report_$(date +%Y-%m-%d_%H-%M-%S).txt"

if ! echo "SEC-TOOL report, $(date)" > "$report"; then
    print_error "Could not save $report"
    exit 1
fi

# "look" tells options 2, 4 and 8 to ask nothing and change nothing
# 2>&1 also saves error messages. tee -a shows the text and adds it to the file
for name in system_info login_detector process_checker permission_checker port_inspector \
    service_checker nmap_scanner file_checker account_checker startup_checker; do
    bash "modules/$name.sh" look 2>&1 | tee -a "$report"
done

# Remove the color codes, so the file is easy to read
sed -i 's/\x1b\[[0-9;]*m//g' "$report"

# grep -c counts the lines
warnings=$(grep -c '^\[WARNING\]' "$report")
errors=$(grep -c '^\[ERROR\]' "$report")

print_title "Result"
if [ "$warnings" -eq 0 ]; then
    print_ok "No warnings"
else
    print_warning "Warnings found: $warnings. Scroll up, or open the report, to read them"
fi
if [ "$errors" -gt 0 ]; then
    print_error "Checks that did not work: $errors. This scan is not complete"
fi
echo "Report saved in $report"
