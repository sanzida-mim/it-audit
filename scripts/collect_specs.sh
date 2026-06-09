#!/bin/bash

# Collect system specifications for IT audit
# Outputs: hostname, serial, os_version, cpu_model, ram_gb, total_disk_gb, free_disk_gb, free_disk_percent

HOSTNAME=$(hostname)

# Get serial number (Linux)
SERIAL=$(sudo dmidecode -t system | grep "Serial Number:" | awk '{print $3}' || echo "N/A")

# Get OS version
OS_VERSION=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d'"' -f2 || echo "Unknown")

# Get CPU model
CPU_MODEL=$(lscpu | grep "Model name:" | cut -d':' -f2 | sed 's/^ *//' || echo "Unknown")

# Get RAM in GB
RAM_GB=$(free -m | awk '/Mem:/ {print $2/1024}')

# Get total disk size in GB (main drive /)
TOTAL_DISK_GB=$(df -m / | awk '/\/$/ {print $2/1024}')

# Get free disk space in GB
FREE_DISK_GB=$(df -m / | awk '/\/$/ {print $4/1024}')

# Get free disk percentage
FREE_DISK_PERCENT=$(df / | awk '/\/$/ {print $5}' | tr -d '%')

# Output as CSV line (no header)
echo "$HOSTNAME,$SERIAL,$OS_VERSION,$CPU_MODEL,$RAM_GB,$TOTAL_DISK_GB,$FREE_DISK_GB,$FREE_DISK_PERCENT"