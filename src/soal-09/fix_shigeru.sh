#!/bin/bash
# Jalankan di Shigeru untuk memperbaiki seluruh sabotase break_routing.sh
ip rule del iif eth1 lookup 100 priority 90 2>/dev/null
ip route flush table 100 2>/dev/null
ip route del blackhole 192.218.4.72/29 2>/dev/null

bash /root/shigeru.sh
sysctl net.ipv4.ip_forward && ip r && ip rule show
