#!/bin/bash
# Soal 4: Source NAT (MASQUERADE) hanya untuk prefix internal keluar lewat NAT1 (eth0)
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 192.218.0.0/16 -o eth0 -j MASQUERADE
