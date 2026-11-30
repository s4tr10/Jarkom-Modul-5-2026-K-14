#!/bin/bash
# Soal 2: IP Forwarding
sysctl -w net.ipv4.ip_forward=1

# Soal 3: Static Routing Minimal & 4 Ringkasan CIDR pada Gendou
# Cabang Yui (via 192.218.4.110) - 7 subnet diringkas menjadi 6 rute
ip route replace 192.218.0.0/23 via 192.218.4.110
ip route replace 192.218.3.0/25 via 192.218.4.110
ip route replace 192.218.4.0/27 via 192.218.4.110
ip route replace 192.218.4.32/28 via 192.218.4.110
ip route replace 192.218.4.152/29 via 192.218.4.110
ip route replace 192.218.4.160/30 via 192.218.4.110

# Cabang Hikari (via 192.218.4.114)
ip route replace 192.218.2.0/24 via 192.218.4.114
ip route replace 192.218.3.224/27 via 192.218.4.114
ip route replace 192.218.4.164/30 via 192.218.4.114

# Cabang Asuka (via 192.218.4.118) - 5 subnet diringkas menjadi 4 rute
ip route replace 192.218.3.128/26 via 192.218.4.118
ip route replace 192.218.4.48/29 via 192.218.4.118
ip route replace 192.218.4.96/30 via 192.218.4.118
ip route replace 192.218.4.144/29 via 192.218.4.118

# Cabang Kaji (via 192.218.4.122) & Misato (via 192.218.4.126)
ip route replace 192.218.4.100/30 via 192.218.4.122
ip route replace 192.218.4.64/29 via 192.218.4.126

# Cabang Shigeru (via 192.218.4.130) - 3 subnet diringkas menjadi 2 rute
ip route replace 192.218.4.80/28 via 192.218.4.130
ip route replace 192.218.4.168/30 via 192.218.4.130

# Cabang Fuyutsuki (via 192.218.4.134) - 5 subnet diringkas menjadi 4 rute
ip route replace 192.218.3.192/27 via 192.218.4.134
ip route replace 192.218.4.56/29 via 192.218.4.134
ip route replace 192.218.4.72/29 via 192.218.4.134
ip route replace 192.218.4.136/29 via 192.218.4.134
