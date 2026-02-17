#!/bin/bash
# dns-port-scan.sh
# Scans a /24 network for a specific open TCP port using /dev/tcp
# Usage: ./dns-port-scan.sh <network_prefix> <port>
# Example: ./dns-port-scan.sh 10.0.5 53

network=$1
port=$2

if [ -z "$network" ] || [ -z "$port" ]; then
    echo "Usage: ./dns-port-scan.sh <network_prefix> <port>"
    echo "Example: ./dns-port-scan.sh 10.0.5 53"
    exit 1
fi

for host in $(seq 1 254); do
    timeout 1 bash -c "echo >/dev/tcp/$network.$host/$port" 2>/dev/null &&
        echo "$network.$host is open on port $port"
done
