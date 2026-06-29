#!/bin/bash

get_cpu_usage(){

    echo "============================================"
    echo "#              CPU  Usage                  #"
    echo "============================================"
    echo

    echo "Cores:" "$(nproc)"
    echo "Usage:" "$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')" "%"
    echo

    echo "=== Load Average ==="
    echo " 1m :" "$(uptime | awk '{print $8}' | tr -d ',')"
    echo " 5m :" "$(uptime | awk '{print $9}' | tr -d ',')"
    echo " 15m :" "$(uptime | awk '{print $10}')"
    echo

    echo "=== Top CPU consumers ==="
    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6 | column -t
    echo

}