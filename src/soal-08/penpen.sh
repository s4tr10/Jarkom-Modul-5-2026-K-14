#!/bin/bash
dpkg -s iptables netcat-traditional >/dev/null 2>&1 || {
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional
}

printf '#!/bin/sh\necho "Welcome to %s"\n' "$(hostname)" > /root/reply80.sh
chmod +x /root/reply80.sh

pkill -f "nc.traditional -l -p 80" 2>/dev/null
( while true; do nc.traditional -l -p 80 -e /root/reply80.sh; done ) &
