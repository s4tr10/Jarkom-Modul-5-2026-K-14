#!/bin/bash
# Jalankan di Shigeru setelah break_routing.sh untuk mendiagnosis penyebab sabotase
echo "=== IP_FORWARD ===" && sysctl net.ipv4.ip_forward
echo "=== INTERFACES ===" && ip -br a
echo "=== ROUTES ===" && ip r
echo "=== IP RULE ===" && ip rule show
echo "=== TABLE 100 ===" && ip route show table 100
echo "=== IPTABLES FILTER ===" && (iptables -S 2>/dev/null || echo "no iptables")
echo "=== IPTABLES NAT ===" && (iptables -t nat -S 2>/dev/null || echo "no iptables nat")
