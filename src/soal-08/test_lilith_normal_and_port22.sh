#!/bin/bash
# Jalankan di node Lilith untuk menguji layanan normal dan port tertutup (22)
nc -w 2 192.218.3.194 80
nc -w 2 192.218.4.106 80
nc -w 2 192.218.4.106 8080

time nc -v -w 3 192.218.3.194 22; echo "exit=$?"
time nc -v -w 3 192.218.4.106 22; echo "exit=$?"
