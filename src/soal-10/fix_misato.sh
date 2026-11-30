#!/bin/bash
# Jalankan di Misato untuk membersihkan SNAT sabotase pada POSTROUTING
iptables -t nat -F POSTROUTING
iptables -t nat -S
