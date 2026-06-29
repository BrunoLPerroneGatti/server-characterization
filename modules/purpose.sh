#!/bin/bash

get_purpose(){
    echo "============================================"
    echo "#            Server purpose                #"
    echo "============================================"
    echo
    echo "=== LISTENING PORTS ==="
    echo
    ss -tulpn

    echo
    echo "=== RUNNING SERVICES ==="
    echo
    systemctl list-units --type=service --state=running --no-pager
    echo

}