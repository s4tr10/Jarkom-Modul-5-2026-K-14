#!/bin/bash
# Soal 2: Tarik IP DHCP dari NAT1 pada interface eth0 Gendou
/gns3/bin/udhcpc -i eth0 -t 5 -n -q -s /gns3/etc/udhcpc/default.script
ip -br a show eth0
