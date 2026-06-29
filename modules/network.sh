#!/bin/bash

get_network_info(){

    echo "============================================"
    echo "#            Network Status                #"
    echo "============================================"
    echo

    echo "=== Interfaces & IP Addresses ==="
    ip -brief addr
    echo

    echo "=== Routing Table ==="
    ip route
    echo

    echo "=== DNS Configuration ==="
    grep -E '^nameserver|^search' /etc/resolv.conf
    echo

    echo "=== Active Connections ==="
    ss -tupn | head -n 10
    echo

}