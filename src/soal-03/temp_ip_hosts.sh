#!/bin/bash
# Soal 3-5: Perintah IP dan gateway sementara untuk node uji (jalankan sesuai node masing-masing)

# === Node Armisael ===
# ip addr replace 192.218.4.83/29 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.4.81

# === Node Lilith ===
# ip addr replace 192.218.4.74/29 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.4.73

# === Node Sachiel ===
# ip addr replace 192.218.3.130/26 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.3.129

# === Node Comm-Net ===
# ip addr replace 192.218.2.2/24 dev eth0 && ip link set eth0 up && ip route replace default via 192.218.2.1
