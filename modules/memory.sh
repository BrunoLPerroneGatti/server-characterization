#!/bin/bash

get_memory_usage(){

    echo "============================================"
    echo "#            Memory  Usage                 #"
    echo "============================================"
    echo

    free -h
    echo

    echo "=== Top Memory Consumers ==="
    ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6 | column -t
    echo

    echo "=== Recent OOM (out of memory) events ==="
    
    if ! journalctl -k --since "24 hours ago" | grep -Ei 'oom|out of memory'
    then
        echo "No recent OOM events."
    fi
    echo
}