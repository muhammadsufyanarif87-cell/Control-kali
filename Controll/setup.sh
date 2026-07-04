#!/bin/bash

clear

# Colors

RED="\e[31m"

GREEN="\e[32m"

YELLOW="\e[33m"

BLUE="\e[34m"

MAGENTA="\e[35m"

CYAN="\e[36m"

WHITE="\e[37m"

RESET="\e[0m"

# Logo desinge 


echo -e "  ${GREEN}
   ______            __             ____
  / ____/___  ____  / /__________  / / /
 / /   / __ \/ __ \/ __/ ___/ __ \/ / / 
/ /___/ /_/ / / / / /_/ /  / /_/ / / /  
\____/\____/_/ /_/\__/_/   \____/_/_/   
${RESET} "
echo -e " ${RED}                    Version :0.1 ${RESET} "


echo -e "${GREEN}1  Terminal update${RESET}"

echo -e "${GREEN}2  Terminal upgrade${RESET}"

echo -e "${GREEN}3  Terminal Fix Broken${RESET}"

echo -e "${GREEN}4  APT clear${RESET}"

echo -e "${GREEN}5  Install Python3${RESET}"

echo -e "${GREEN}6  Install git${RESET}"

echo -e "${GREEN}7  Install wget${RESET}"

echo -e "${GREEN}8  Install figlet${RESET}"

echo -e "${GREEN}9  Install bash${RESET}"

echo -e "${GREEN}10 IP Check${RESET}"

echo -e "${GREEN}11 IP Route${RESET}"

echo -e "${GREEN}12 Super Root Permission${RESET}"

echo -e "${GREEN}13 Shutdown Computer${RESET}"

echo -e "${GREEN}14 Restart${RESET}"

echo -e "${GREEN}15 Check ip 0..200${RESET}"

echo -e "${GREEN}16 More Tools & and options${RESET}"

echo -e "${RED}00 Exit Tool${RESET}"


while true
do

    read -p  "Enter Number:  " choice

    if [ "$choice" = "1" ]; then
        sudo apt update

    elif [ "$choice" = "2" ]; then
        sudo apt upgrade -y

    elif [ "$choice" = "3" ]; then
        sudo apt --fix-broken install

    elif [ "$choice" = "4" ]; then
        sudo apt clean

    elif [ "$choice" = "5" ]; then
        sudo apt install python3 -y

    elif [ "$choice" = "6" ]; then
        sudo apt install git -y

    elif [ "$choice" = "7" ]; then
        sudo apt install wget -y

    elif [ "$choice" = "8" ]; then
        sudo apt install figlet -y

    elif [ "$choice" = "9" ]; then
        sudo apt install bash -y

    elif [ "$choice" = "10" ]; then
        ifconfig

    elif [ "$choice" = "11" ]; then
        ip route

    elif [ "$choice" = "12" ]; then
        sudo su

    elif [ "$choice" = "13" ]; then
        poweroff

    elif [ "$choice" = "14" ]; then
        reboot

    elif [ "$choice" = "00" ]; then
        echo -e "${GREEN}Thanks for using Control Tool!${RESET}"
        exit

    elif [ "$choice" = "15" ]; then
        for i in {1..200}
        do
            ip="192.168.1.$i"

            if ping -c 1 -W 1 "$ip" >/dev/null 2>&1; then
                echo "$ip is UP"
                sleep 1
            else
                echo "$ip is DOWN"
        fi
        done

    elif [ "$choice" = "16" ]; then
        echo -e "${CYAN} Sorry! But this version for enif Options please wait for  version 0.2 ${RESET}"

    else
        echo -e "${RED} Invalid option choice Please try again! ${RESET}"
    fi
done