#!/bin/sh
# Buat chain jika belum ada
iptables -N PENPEN-ALLOW 2>/dev/null || true
# Kosongkan chain khusus
iptables -F PENPEN-ALLOW
# Staff Geoffront
iptables -A PENPEN-ALLOW -s 192.218.4.74   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.75   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
# Para Pilot
iptables -A PENPEN-ALLOW -s 192.218.4.66   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.67   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.68   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.3.130   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
# Dummy Plug
iptables -A PENPEN-ALLOW -s 192.218.4.102   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.50   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
iptables -A PENPEN-ALLOW -s 192.218.4.51   -p tcp --dport 5000   -m time --timestart 00:00 --timestop 23:00 --kerneltz   -j ACCEPT
# Tolak semua IP lain atau akses di luar jam
iptables -A PENPEN-ALLOW -p tcp --dport 5000 -j DROP
# Bersihkan rule lama yang menuju chain ini
iptables -D INPUT -p tcp --dport 5000 -j PENPEN-ALLOW 2>/dev/null || true
# Izinkan koneksi yang sudah established
iptables -C INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
# Izinkan localhost
iptables -C INPUT -i lo -j ACCEPT 2>/dev/null || iptables -A INPUT -i lo -j ACCEPT
# Hubungkan port 5000 ke chain khusus
iptables -A INPUT -p tcp --dport 5000 -j PENPEN-ALLOW
echo "[+] Firewall Pen-Pen configured"
echo "[+] IP: 192.218.3.194"
echo "[+] Port: TCP 5000"
echo "[+] Allowed IPs: Group allowlist"
echo "[+] Access time: 00:00 - 22:59 WIB"
