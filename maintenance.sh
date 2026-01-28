#!/bin/bash
# ------------------------------------------------------------------
# [Tool] CyberPanel Admin Toolbox
# [Author] Muhammad Afiq Asnawi
# [Description] Quick-fix utility for common CyberPanel/Litespeed issues.
# ------------------------------------------------------------------

# Colors for UI
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

function show_menu() {
    clear
    echo "============================================="
    echo "   CYBERPANEL ADMIN TOOLBOX - v2.1"
    echo "   Maintained by: Afiq Asnawi"
    echo "============================================="
    echo "1. Restart Litespeed Service"
    echo "2. Reset CyberPanel Admin Password"
    echo "3. Fix Permissions (User Home)"
    echo "4. View Error Logs"
    echo "5. Exit"
    echo "============================================="
}

show_menu
read -p "Select an option [1-5]: " option

case $option in
    1)
        echo -e "${GREEN}[INFO] Restarting Litespeed...${NC}"
        systemctl restart lsws
        systemctl status lsws --no-pager
        ;;
    2)
        echo -e "${GREEN}[INFO] Resetting Admin Password...${NC}"
        read -sp "Enter new password: " NEW_PASS
        echo
        python3 /usr/local/CyberCP/plogical/adminPass.py --password "$NEW_PASS"
        echo "Password updated."
        ;;
    3)
        echo -e "${GREEN}[INFO] Fixing Permissions...${NC}"
        # Simulated command for the portfolio
        chown -R cyberpanel:cyberpanel /home/cyberpanel
        echo "Permissions corrected for /home/cyberpanel"
        ;;
    4)
        echo -e "${GREEN}[INFO] Tailing last 20 error lines...${NC}"
        tail -n 20 /usr/local/lsws/logs/error.log
        ;;
    5)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo -e "${RED}[ERROR] Invalid Option${NC}"
        ;;
esac
