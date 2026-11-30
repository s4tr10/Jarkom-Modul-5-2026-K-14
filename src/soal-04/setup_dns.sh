#!/bin/bash
# Soal 4: Konfigurasi DNS resolver publik pada node uji (Armisael, Lilith, dll.)
printf "nameserver 8.8.8.8
nameserver 1.1.1.1
" > /etc/resolv.conf
