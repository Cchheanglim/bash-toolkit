#!/bin/bash
# Colors and messages. Other scripts load this file with "source".

RED='\033[1;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
GREY='\033[0;37m'
UNDERLINE='\033[4m'
RESET='\033[0m'

show_logo() {
    printf "$RED"
    cat <<'LOGO'
 ███████╗███████╗ ██████╗      ████████╗ ██████╗  ██████╗ ██╗
 ██╔════╝██╔════╝██╔════╝      ╚══██╔══╝██╔═══██╗██╔═══██╗██║
 ███████╗█████╗  ██║     █████╗   ██║   ██║   ██║██║   ██║██║
 ╚════██║██╔══╝  ██║     ╚════╝   ██║   ██║   ██║██║   ██║██║
 ███████║███████╗╚██████╗         ██║   ╚██████╔╝╚██████╔╝███████╗
 ╚══════╝╚══════╝ ╚═════╝         ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝ v1
LOGO
    printf "$RESET\n"
    printf " ${YELLOW}${UNDERLINE}Version:${RESET} ${GREEN}1${RESET}          "
    printf "${YELLOW}${UNDERLINE}CTRL+C:${RESET} ${GREEN}exit${RESET}          "
    printf "${YELLOW}${UNDERLINE}Authors:${RESET} ${GREEN}Lim, Yong${RESET}\n\n"
}

print_title() {
    printf "\n${CYAN}== %s ==${RESET}\n" "$1"
}

print_ok() {
    printf "${GREEN}[OK]${RESET} %s\n" "$1"
}

print_warning() {
    printf "${YELLOW}[WARNING]${RESET} %s\n" "$1"
}

print_error() {
    printf "${RED}[ERROR]${RESET} %s\n" "$1"
}
