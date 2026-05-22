#!/bin/bash
BALANCE=0
confirm_purchase() {
    local price=$1 
    
    if (( $(echo "$BALANCE < $price" | bc) )); then
        echo -e "\nError: Insufficient balance. Your balance is Br. $BALANCE, but this package costs Br. $price.\n"
        return 1
    fi

    echo -e "\nYou have chosen to purchase a package costing Br. $price."
    echo "1. To confirm"
    echo "* back "
    read confirm
    
    if [ "$confirm" == "1" ]; then
        # Subtract price from balance using bc (handles decimal points if any)
        BALANCE=$(echo "$BALANCE - $price" | bc)
        echo -e "\nYou purchased successfully!"
        echo -e "Remaining Balance: Br. $BALANCE\n"
        return 0
    elif [ "$confirm" == "*" ]; then
        return 1
    else
        echo -e "\nConnection or MMI code problem\n"
        return 1
    fi
}

check_phone() {
    echo "Enter phone number: "
    read phone
    
    phone=$(echo "$phone" | tr -d ' -')
    
    if [[ $phone =~ ^09[0-9]{8}$ ]] || 
       [[ $phone =~ ^\+2519[0-9]{8}$ ]] ; then
        return 0
    else
        echo "Invalid phone number, try again."
        return 1
    fi
}

while true; do
    echo "Dial *999#"
    read call
    if [ "$call" != "*999#" ]; then
        echo "Try again"
        continue
    fi

    echo "Enter your current balance (Br.): "
    read BALANCE
    # Basic validation to ensure balance is a number
    if [[ ! $BALANCE =~ ^[0-9]+(\.[0-9]*)?$ ]]; then
        echo "Invalid balance amount. Starting with Br. 0"
        continue
    fi

    while true; do
        echo -e "\nWelcome to Ethio Gebeta Package [Current Balance: Br. $BALANCE]"
        echo "1. Internet"
        echo "2. Voice"
        echo "3. Social Media"
        echo "0. Exit"
        read main
        [ "$main" == "0" ] && exit 0
        [ "$main" == "*" ] && break

        case $main in
        # Internet Section
            1) 
                while true; do
                    echo -e "\nInternet Package\n1. For Self\n2. For Gift\n* back"
                    read type
                    [ "$type" == "*" ] && break

                    case $type in
                        1) 
                            while true; do
                                echo -e "\nInternet Package (Self)\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read choice
                                [ "$choice" == "*" ] && break

                                case $choice in
                                    1)
                                        echo "Daily "
                                        echo "1. Br.5 for 100mb"                    
                                        echo "2. Br.10 for 200mb"                                        
                                        read pkg
                                        [ "$pkg" == "*" ] && break
                                        if [ "$pkg" == "1" ]; then confirm_purchase 5 && break 2; fi
                                        if [ "$pkg" == "2" ]; then confirm_purchase 10 && break 2; fi ;;
                                    2)
                                        echo "weekly "
                                        echo "1. Br.50 for 650mb"                    
                                        echo "2. Br.70 for 1GB" 
                                        read wpkg
                                        [ "$wpkg" == "*" ] && break
                                        if [ "$wpkg" == "1" ]; then confirm_purchase 50 && break 2; fi
                                        if [ "$wpkg" == "2" ]; then confirm_purchase 70 && break 2; fi ;;
                                    3)
                                        echo "monthly "
                                        echo "1. Br.150 for 3GB"
                                        echo "2. Br.250 for 6GB"
                                        read mpkg
                                        [ "$mpkg" == "*" ] && break
                                        if [ "$mpkg" == "1" ]; then confirm_purchase 150 && break 2; fi
                                        if [ "$mpkg" == "2" ]; then confirm_purchase 250 && break 2; fi ;;
                                esac
                            done ;;
                        2) 
                            while true; do
                                echo -e "\nInternet Gift Package\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read choice
                                [ "$choice" == "*" ] && break

                                case $choice in
                                    1)
                                       echo "Daily "
                                        echo "1. Br.5 for 100mb"                    
                                        echo "2. Br.10 for 200mb"                                         
                                        read pkg
                                        [ "$pkg" == "*" ] && break
                                        if [ "$pkg" == "1" ]; then check_phone && confirm_purchase 5 && break 2; fi
                                        if [ "$pkg" == "2" ]; then check_phone && confirm_purchase 10 && break 2; fi ;;
                                    2)
                                        echo "weekly "
                                        echo "1. Br.50 for 650mb"                    
                                        echo "2. Br.70 for 1GB" 
                                        read wpkg
                                        [ "$wpkg" == "*" ] && break
                                        if [ "$wpkg" == "1" ]; then check_phone && confirm_purchase 50 && break 2; fi
                                        if [ "$wpkg" == "2" ]; then check_phone && confirm_purchase 70 && break 2; fi ;;
                                    3)
                                        echo "monthly "
                                        echo "1. Br.150 for 3GB"
                                        echo "2. Br.250 for 6GB"
                                        read mpkg
                                        [ "$mpkg" == "*" ] && break
                                        if [ "$mpkg" == "1" ]; then check_phone && confirm_purchase 150 && break 2; fi
                                        if [ "$mpkg" == "2" ]; then check_phone && confirm_purchase 250 && break 2; fi ;;
                                esac
                            done ;;
                    esac
                done ;;

                # Voice Section
            2) 
                while true; do
                    echo -e "\nVoice Package\n1. For Self\n2. For Gift\n* back"
                    read voiceDest
                    [ "$voiceDest" == "*" ] && break

                    case $voiceDest in
                        1) 
                            while true; do
                                echo -e "\nVoice (Self)\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read voicechoice
                                [ "$voicechoice" == "*" ] && break

                                case $voicechoice in
                                    1)
                                      echo "Daily "
                                        echo "1. Br.5 for 100min"                    
                                        echo "2. Br.10 for 200min"
                                        read pkg
                                        if [ "$pkg" == "1" ]; then confirm_purchase 5 && break 2; fi
                                        if [ "$pkg" == "2" ]; then confirm_purchase 10 && break 2; fi ;;
                                    2)
                                        echo "Weekly "
                                        echo "1. Br.25 for 70min"                    
                                        echo "2. Br.35 for 1100min" 
                                        read voiwpkg
                                        if [ "$voiwpkg" == "1" ] ; then confirm_purchase 25 && break 2; fi
                                        if [ "$voiwpkg" == "2" ] ; then confirm_purchase 35 && break 2; fi ;;
                                    3)
                                        echo "Monthly "
                                        echo "1. Br.120 for 500min"
                                        echo "2. Br.200 for 1000min"
                                        read vmpkg
                                        if [ "$vmpkg" == "1" ] ; then confirm_purchase 120 && break 2; fi
                                        if [ "$vmpkg" == "2" ] ; then confirm_purchase 200 && break 2; fi ;;
                                esac
                            done ;;
                        2) 
                            while true; do
                                echo -e "\nVoice Gift\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read giftChoice
                                [ "$giftChoice" == "*" ] && break

                                case $giftChoice in
                                    1)
                                        echo "Daily Gift"
                                        echo "1. Br.5 for 100min"                    
                                        echo "2. Br.10 for 200min"
                                        read dpkg
                                        [ "$dpkg" == "*" ] && break
                                        if [ "$dpkg" == "1" ]; then check_phone && confirm_purchase 5 && break 2; fi
                                        if [ "$dpkg" == "2" ]; then check_phone && confirm_purchase 10 && break 2; fi ;;
                                    2)
                                      echo "Weekly Gift"
                                        echo "1. Br.25 for 70min"                    
                                        echo "2. Br.35 for 1100min"
                                        read wpkg
                                        [ "$wpkg" == "*" ] && break
                                        if [ "$wpkg" == "1" ]; then check_phone && confirm_purchase 25 && break 2; fi
                                        if [ "$wpkg" == "2" ]; then check_phone && confirm_purchase 35 && break 2; fi ;;
                                    3)
                                        echo "Monthly Gift"
                                        echo "1. Br.120 for 500min"
                                        echo "2. Br.200 for 1000min"
                                        read vmpkg
                                        [ "$vmpkg" == "*" ] && break
                                        if [ "$vmpkg" == "1" ]; then check_phone && confirm_purchase 120 && break 2; fi
                                        if [ "$vmpkg" == "2" ]; then check_phone && confirm_purchase 200 && break 2; fi ;;
                                esac
                            done ;;
                    esac
                done ;;
                # Social Media Section
                3)
                while true; do
                    echo -e "Social Media Package\n1. For Self\n2. For Gift\n* back"
                    read socialDest
                    [ "$socialDest" == "*" ] && break

                    case $socialDest in
                        1) 
                            while true; do
                                echo -e "\nSocial Media (Self)\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read socialChoice
                                [ "$socialChoice" == "*" ] && break

                                case $socialChoice in
                                    1)
                                    echo "Daily"
                                        echo "1. Br.20 for 1.25 GB Telegram + whatsapp"
                                        echo "2. Br.39 for 2GB Facebook + YouTube + Tiktok"
                                        read pkg
                                        if [ "$pkg" == "1" ]; then confirm_purchase 20 && break 2; fi
                                        if [ "$pkg" == "2" ]; then confirm_purchase 39 && break 2; fi ;;
                                    2)
                                        echo "Weekly"
                                        echo "1. Br.80 for 3 GB Telegram + whatsapp"
                                        echo "2. Br.100 for 4GB Facebook + YouTube + Tiktok"
                                        read socialwpkg
                                        if [ "$socialwpkg" == "1" ]; then confirm_purchase 80 && break 2; fi
                                        if [ "$socialwpkg" == "2" ]; then confirm_purchase 100 && break 2; fi ;;
                                    3)
                                        echo "Monthly"
                                        echo "1. Br.180 for 8GB Telegram + whatsapp"
                                        echo "2. Br.240 for 10GB Facebook + YouTube + Tiktok"
                                        read socialmpkg
                                        if [ "$socialmpkg" == "1" ]; then confirm_purchase 180 && break 2; fi
                                        if [ "$socialmpkg" == "2" ]; then confirm_purchase 240 && break 2; fi ;;
                                esac
                            done ;;
                        2) 
                            while true; do
                                  echo -e "\nSocial Media (Gift)\n1. Daily\n2. Weekly\n3. Monthly\n* back"
                                read socialChoice
                                [ "$socialChoice" == "*" ] && break

                                case $socialChoice in
                                    1)
                                    echo "Daily"
                                        echo "1. Br.20 for 1.25 GB Telegram + whatsapp"
                                        echo "2. Br.39 for 2GB Facebook + YouTube + Tiktok"
                                        read pkg
                                        if [ "$pkg" == "1" ]; then check_phone && confirm_purchase 20 && break 2; fi
                                        if [ "$pkg" == "2" ]; then check_phone && confirm_purchase 39 && break 2; fi ;;
                                    2)
                                        echo "Weekly"
                                        echo "1. Br.80 for 3 GB Telegram + whatsapp"
                                        echo "2. Br.100 for 4GB Facebook + YouTube + Tiktok"
                                        read socialwpkg
                                        if [ "$socialwpkg" == "1" ]; then check_phone && confirm_purchase 80 && break 2; fi
                                        if [ "$socialwpkg" == "2" ]; then check_phone && confirm_purchase 100 && break 2; fi ;;
                                    3)
                                        echo "Monthly"
                                        echo "1. Br.180 for 8GB Telegram + whatsapp"
                                        echo "2. Br.240 for 10GB Facebook + YouTube + Tiktok"
                                        read socialmpkg
                                        if [ "$socialmpkg" == "1" ]; then check_phone && confirm_purchase 180 && break 2; fi
                                        if [ "$socialmpkg" == "2" ]; then check_phone && confirm_purchase 240 && break 2; fi ;;
                                esac
                            done ;;
                    esac
                done ;;
        esac
    done
done