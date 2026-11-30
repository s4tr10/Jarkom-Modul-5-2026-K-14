#!/bin/bash
# Soal 2: Aktifkan IPv4 forwarding di setiap router
sysctl -w net.ipv4.ip_forward=1
