#!/bin/bash
echo "============================"
echo "    LINUX SERVER REPORT     "
echo "============================"

echo "Hostname:"
hostname

echo " "
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo " "
echo "Kernel Version:"
uname -r

echo " "
echo "System uptime:"
uptime

echo " "
echo "CPU Information:"
lscpu | grep "Model name"

echo " "
echo "Memory Usage:"
free -h

echo " "
echo "Disk Usage:"
df -h

echo " "
echo "TP Address:"
hostname -I

echo " "
echo "Current User:"
whoami

echo "==========================="
echo "       Report completed    "
echo "==========================="
