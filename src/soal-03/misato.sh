#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.218.4.125
