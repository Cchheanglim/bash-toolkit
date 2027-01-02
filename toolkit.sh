#!/bin/bash
# SEC-TOOL: the main menu. Start it with: ./toolkit.sh

# Go to the toolkit folder, so it works when started from anywhere
cd "$(dirname "$0")" || exit 1
source lib/ui.sh

print_option() {
    printf " ${GREY}%-4s${RESET} ${CYAN}%-30s${RESET}" "[$1]" "$2"
}

show_menu() {
    print_option 1 "System Information"
    print_option 2 "Failed Logins"
    echo
    print_option 3 "Suspicious Processes"
    print_option 4 "Risky Permissions"
    echo
    print_option 5 "Open Ports"
    print_option 6 "Service Checker"
    echo
    print_option 7 "Nmap Scan"
    print_option 8 "File Change Detector"
    echo
    print_option 9 "Account Checker"
    print_option 10 "Startup Checker"
    echo
    print_option 11 "Full Scan and Report"
    print_option 0 "Exit"
    echo
}

run_module() {
    if [ -f "modules/$1" ]; then
        bash "modules/$1"
    else
        print_warning "This option is not built yet"
    fi
}

while true; do
    clear
    show_logo
    show_menu
    printf "\n ${CYAN}Choose an option:${RESET} "
    read -r choice || exit    # CTRL+D also closes the toolkit

    case "$choice" in
        1) run_module system_info.sh ;;
        2) run_module login_detector.sh ;;
        3) run_module process_checker.sh ;;
        4) run_module permission_checker.sh ;;
        5) run_module port_inspector.sh ;;
        6) run_module service_checker.sh ;;
        7) run_module nmap_scanner.sh ;;
        8) run_module file_checker.sh ;;
        9) run_module account_checker.sh ;;
        10) run_module startup_checker.sh ;;
        11) run_module full_scan.sh ;;
        0) print_ok "Goodbye"; exit ;;
        *) print_error "Please type a number from 0 to 11" ;;
    esac

    printf "\nPress Enter to go back to the menu..."
    read -r
done
