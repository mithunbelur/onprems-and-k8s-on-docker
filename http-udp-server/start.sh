#!/bin/sh

# Start snmpd in the background
/usr/sbin/snmpd -f -Lo -C -c snmpd.conf &

./server
