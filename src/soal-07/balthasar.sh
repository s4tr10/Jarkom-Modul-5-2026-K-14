#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

pkill -f "nc.traditional -l -p 5000" 2>/dev/null
pkill -f "nc.traditional -l -p 5001" 2>/dev/null
( while true; do nc.traditional -l -p 5000 >> /var/log/balthasar-5000.log 2>&1; done ) &
( while true; do nc.traditional -l -p 5001 >> /var/log/balthasar-5001.log 2>&1; done ) &
