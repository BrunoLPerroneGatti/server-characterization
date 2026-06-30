# Server Characterization

A Bash script that collects key system information to help identify a server's role, inspect resource utilization, review network configuration, and detect recent system errors.

## Features
- Collect general system information (hostname, operating system, kernel version, and uptime).
- Inspect listening ports and running services to help characterize the server.
- Display CPU usage, load average, and top CPU-consuming processes.
- Display memory usage, top memory-consuming processes, and recent Out-Of-Memory (OOM) events.
- Report disk usage, partitions, and inode utilization.
- Display network interfaces, IP addresses, routing table, DNS configuration, and active connections.
- Show recent system errors from the system journal.
- Execute individual modules or generate a complete report.
- Save the generated report to a file.

## Getting Started

1. Clone the repository

```bash
git clone https://github.com/BrunoLPerroneGatti/server-characterization.git
cd server-characterization
```

2. Make the script executable

```bash
chmod +x server-stats.sh
```

3. Run the script to generate a complete report

```bash
./server-stats.sh
```

- Run specific modules
```bash
./server-stats.sh -m identity,cpu,memory
```

- Save the report to a file
```bash
./server-stats.sh -o report.txt
```

## Example Output
A sample report generated on Debian 13 is available in:
docs/example-report.txt

## Notes
- Some sections require root privileges to access all available system information.
- Recent error and OOM event reporting depend on systemd and journalctl.
- Developed and tested on Debian 13.
