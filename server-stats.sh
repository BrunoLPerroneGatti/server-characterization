#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MOD_DIR="$(cd "${SCRIPT_DIR}/modules" && pwd)"

OUTPUT_FILE=""
MODULES=""

source "${MOD_DIR}/identity.sh"
source "${MOD_DIR}/purpose.sh"
source "${MOD_DIR}/cpu.sh"
source "${MOD_DIR}/memory.sh"
source "${MOD_DIR}/disk.sh"
source "${MOD_DIR}/network.sh"
source "${MOD_DIR}/error.sh"


usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS]... [FILE]
Generates a diagnose and characterization of the local linux server.
By default it shows all the modules.

Options:
  -h, --help      Show this help message
  -m MODULES      Comma-separated list of modules
  -o FILE         Write the output into a FILE

Available modules:
  identity
  purpose
  cpu
  memory
  disk
  network
  error

Examples:
  $(basename "$0")
  $(basename "$0") -m cpu,memory
  $(basename "$0") -m identity,network,error
EOF
}

run_module() {
    case "$1" in
        identity) get_identity ;;
        purpose)  get_purpose ;;
        cpu)      get_cpu_usage ;;
        memory)   get_memory_usage ;;
        disk)     get_disk_usage ;;
        network)  get_network_info ;;
        error)    get_errors ;;
        *)
            echo "Unknown module: $1" >&2
            exit 1
            ;;
    esac
}



while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        -m)
            MODULES="$2"
            shift 2
            ;;
        -o)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1" >&2
            echo
            usage
            exit 1
            ;;
    esac
done

if [[ -n "$OUTPUT_FILE" ]]; then

    exec > "$OUTPUT_FILE"

    echo "============================================"
    echo "      Server Characterization Report"
    echo "============================================"
    echo "Generated: $(date)"
    echo
fi


if [[ -z "$MODULES" ]]; then
    get_identity
    get_purpose
    get_cpu_usage
    get_memory_usage
    get_disk_usage
    get_network_info
    get_errors
else
    IFS=',' read -ra selected_modules <<< "$MODULES"

    for module in "${selected_modules[@]}"; do
        run_module "$module"
    done
fi