#!/bin/bash
# Soal 13: Brankas Balthasar - izinkan hanya Magi-Casper dan semua Pilot ke TCP 5000,5001
iptables -N BALTHASAR-PORTS 2>/dev/null || true
iptables -F BALTHASAR-PORTS

iptables -A BALTHASAR-PORTS -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Izinkan Magi-Casper dan seluruh Pilot (Unit-01, Unit-02, Unit-00, Sachiel)
for ALLOWED_IP in 192.218.4.58 192.218.4.66 192.218.4.67 192.218.4.68 192.218.3.130; do
    iptables -A BALTHASAR-PORTS -s "$ALLOWED_IP" -d 192.218.4.59 -p tcp -m multiport --dports 5000,5001 -j ACCEPT
done

# Tolak seketika untuk sumber lainnya pada port 5000 dan 5001
iptables -A BALTHASAR-PORTS -d 192.218.4.59 -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
iptables -A BALTHASAR-PORTS -j RETURN

iptables -D INPUT -p tcp -m multiport --dports 5000,5001 -j BALTHASAR-PORTS 2>/dev/null || true
iptables -I INPUT 1 -p tcp -m multiport --dports 5000,5001 -j BALTHASAR-PORTS

echo "[+] Firewall Balthasar berhasil dikonfigurasi"
