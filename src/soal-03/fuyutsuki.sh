#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.218.4.133
ip route replace 192.218.3.192/27 via 192.218.4.138
ip route replace 192.218.4.72/29 via 192.218.4.142
