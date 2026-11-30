#!/bin/bash
# Jalankan di Gendou untuk menghapus rule RETURN dan memulihkan MASQUERADE + firewall
bash /root/gendo.sh
iptables -t nat -L POSTROUTING -v -n
