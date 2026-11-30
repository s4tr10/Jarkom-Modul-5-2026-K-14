#!/bin/bash
# Jalankan di node Lilith untuk mengirim pesan ke ketiga node MAGI
echo "Halo Casper 5000 dari Lilith" | nc -w 1 192.218.4.58 5000
echo "Halo Balthasar 5000 dari Lilith" | nc -w 1 192.218.4.59 5000
echo "Halo Balthasar 5001 dari Lilith" | nc -w 1 192.218.4.59 5001
echo "Halo Melchior 5000 dari Lilith" | nc -w 1 192.218.4.60 5000
