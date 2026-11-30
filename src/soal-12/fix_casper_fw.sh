#!/bin/bash
# Soal 12: Perbaikan firewall Magi-Casper setelah break_fw.sh tanpa membatalkan hardening
iptables -D OUTPUT -p udp --dport 53 -j DROP 2>/dev/null
iptables -C INPUT -i lo -j ACCEPT 2>/dev/null || iptables -I INPUT 1 -i lo -j ACCEPT
iptables -C INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null ||     iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -C INPUT -p tcp -s 192.218.4.68 --dport 5000 -m conntrack --ctstate NEW -j ACCEPT 2>/dev/null ||     iptables -I INPUT 3 -p tcp -s 192.218.4.68 --dport 5000 -m conntrack --ctstate NEW -j ACCEPT
