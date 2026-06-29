#!/bin/bash

get_errors(){

    echo "============================================"
    echo "#            Recent errors                 #"
    echo "============================================"
    echo

    journalctl -p err --since "24 hours ago" --no-pager
}