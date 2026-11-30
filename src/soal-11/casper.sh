#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

pkill -f "nc.traditional -l -p 5000" 2>/dev/null
( while true; do nc.traditional -l -p 5000 >> /var/log/casper-5000.log 2>&1; done ) &

iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null ||     iptables -I INPUT 1 -p icmp --icmp-type echo-request -j DROP
