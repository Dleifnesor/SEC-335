#!/bin/bash
# dns-resolver.sh
# Performs reverse DNS lookups across a /24 network using a specified DNS server
# Usage: ./dns-resolver.sh <network_prefix> <dns_server>
# Example: ./dns-resolver.sh 10.0.5 10.0.5.22

network=$1
dns_server=$2

if [ -z "$network" ] || [ -z "$dns_server" ]; then
    echo "Usage: ./dns-resolver.sh <network_prefix> <dns_server>"
    echo "Example: ./dns-resolver.sh 10.0.5 10.0.5.22"
    exit 1
fi

for host in $(seq 1 254); do
    result=$(nslookup "$network.$host" "$dns_server" 2>/dev/null | grep "name =" | awk '{print $NF}')
    if [ -n "$result" ]; then
        echo "$network.$host  -  $result"
    fi
done
