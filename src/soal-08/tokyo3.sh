#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

printf '#!/bin/sh\necho "Welcome to %s"\n' "$(hostname)" > /root/reply80.sh
printf '#!/bin/sh\necho "syifa imutz"\n' > /root/reply8080.sh
chmod +x /root/reply80.sh /root/reply8080.sh

pkill -f "nc.traditional -l -p 80" 2>/dev/null
pkill -f "nc.traditional -l -p 8080" 2>/dev/null
( while true; do nc.traditional -l -p 80 -e /root/reply80.sh; done ) &
( while true; do nc.traditional -l -p 8080 -e /root/reply8080.sh; done ) &
