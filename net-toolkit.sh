#!/data/data/com.termux/files/usr/bin/bash
# Net Toolkit — menu-driven network tool for Termux / Linux
# Author: Nicholas Andrews | github.com/nicholas-andrews-it
# Use only on networks and devices you own or are authorized to test.

G='\033[1;32m'; C='\033[1;36m'; Y='\033[1;33m'; R='\033[1;31m'; N='\033[0m'
NET="192.168.0.0/24"
myip() { python3 -c "import socket;s=socket.socket(socket.AF_INET,socket.SOCK_DGRAM);s.connect(('8.8.8.8',80));print(s.getsockname()[0]);s.close()" 2>/dev/null; }

while true; do
  clear
  echo -e "${G}#############################${N}"
  echo -e "${G}#     NET TOOLKIT           #${N}"
  echo -e "${G}#############################${N}"
  echo -e " ${Y}1)${N} Scan my network ${C}($NET)${N}"
  echo -e " ${Y}2)${N} Scan ports on a device"
  echo -e " ${Y}3)${N} Ping a device"
  echo -e " ${Y}4)${N} Look up a website"
  echo -e " ${Y}5)${N} Show my info"
  echo -e " ${Y}6)${N} Change network"
  echo -e " ${Y}0)${N} Exit"
  echo -e "${G}#############################${N}"
  read -p " Pick: " c
  case "$c" in
    1) echo -e "${G}Scanning $NET ...${N}"; nmap -sn "$NET" | tee "$HOME/.nkscan"; n=$(grep -c "scan report for" "$HOME/.nkscan"); echo -e "${G}>> Found $n devices online${N}"; read -p "Enter to continue..." ;;
    2) read -p "Device IP: " t; nmap "$t"; read -p "Enter to continue..." ;;
    3) read -p "Device IP: " t; ping -c 4 "$t"; read -p "Enter to continue..." ;;
    4) read -p "Website (e.g. google.com): " w; echo -e "${G}Looking up $w ...${N}"; ping -c 3 "$w"; read -p "Enter to continue..." ;;
    5) echo -e "${C}--- MY INFO ---${N}"; echo -e " Local IP: ${G}$(myip)${N}"; echo -e " Device:   ${G}$(getprop ro.product.model 2>/dev/null)${N}"; echo -e " Network:  ${G}$NET${N}"; read -p "Enter to continue..." ;;
    6) read -p "New network: " NET ;;
    0) echo -e "${R}Later!${N}"; exit 0 ;;
    *) echo -e "${R}Not valid${N}"; sleep 1 ;;
  esac
done
