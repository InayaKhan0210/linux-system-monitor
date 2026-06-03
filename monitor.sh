#!/bin/bash

echo "========================"
echo " SYSTEM MONITOR DASHBOARD"
echo "========================"

echo ""
echo "Current User: $(whoami)"

echo ""
echo "System Uptime:"
wmic os get lastbootuptime

echo ""
echo "CPU Usage:"
wmic cpu get loadpercentage

echo ""
echo "Memory Usage:"
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Value

echo ""
echo "Disk Usage:"
wmic logicaldisk get caption,size,freespace

echo ""
echo "========================"
echo " END OF REPORT"
echo "========================"