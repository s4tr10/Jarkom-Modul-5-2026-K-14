#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.218.4.117
ip route replace 192.218.3.128/26 via 192.218.4.146
ip route replace 192.218.4.48/29 via 192.218.4.150
