#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.218.4.129
ip route replace 192.218.4.88/29 via 192.218.4.170
