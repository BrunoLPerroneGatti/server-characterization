#!/bin/bash

get_identity (){
    echo "============================================"
    echo "#             System info                  #"
    echo "============================================"
    echo

    echo "Hostname:" "$(hostname -f)"
    echo "Operating System:" "$(hostnamectl | grep -i "operating system" | cut -d ":" -f 2)"
    echo "Kernel:" "$(uname -r)"
    echo "Uptime:" "$(uptime -p)"
    echo
}
