#!/usr/bin/env bash
# Author: Dhani Singh
set -eu
export LC_ALL=C

printf 'System information | Dhani Singh | Roll No. 48 | %s\n\n' "$(date +%F)"
lscpu | awk -F ': *' '
    $1 == "Model name" { print "CPU model: " $2 }
    $1 == "Core(s) per socket" { cores = $2 }
    $1 == "Socket(s)" { sockets = $2 }
    END { print "CPU cores: " cores * sockets }
'
free -h | awk '$1 == "Mem:" { print "Memory total: " $2 "\nMemory used: " $3 }'
printf '\nTop 3 processes by CPU usage\n'
ps -eo pid,comm,%cpu --no-headers | sort -k3,3nr | head -n 3
printf '\nReport generated successfully.\n'
