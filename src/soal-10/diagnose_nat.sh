#!/bin/bash
# Jalankan di Misato dan Gendou setelah break_nat.sh
echo "=== HOST: $(hostname) ==="
sysctl net.ipv4.ip_forward
echo "--- ROUTES ---" && ip r
echo "--- IP RULE ---" && ip rule show
echo "--- IPTABLES FILTER ---" && iptables -S
echo "--- IPTABLES NAT ---" && iptables -t nat -S
echo "--- IPTABLES NAT VERBOSE ---" && iptables -t nat -L -v -n
echo "--- IPTABLES MANGLE ---" && iptables -t mangle -S
