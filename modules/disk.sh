#!/bin/bash

get_disk_usage(){

    echo "============================================"
    echo "#            Disk Usage                    #"
    echo "============================================"
    echo

    df -hT
    echo
    echo "=== Partitions ==="
    lsblk
    echo
    echo "=== Inode usage ==="
    df -i
    echo

}