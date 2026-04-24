#!/bin/bash

echo "=============================="
echo "   SYSTEM HEALTH REPORT"
echo "   Date: $(date)"
echo "=============================="

# CPU Usage
echo ""
echo "🖥️  CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "   Used: " $2 "%"}'

# Memory Usage
echo ""
echo "💾 Memory Usage:"
free -h | awk '/^Mem:/ {print "   Total: "$2"  Used: "$3"  Free: "$4}'

# Disk Usage
echo ""
echo "💿 Disk Usage:"
df -h / | awk 'NR==2 {print "   Total: "$2"  Used: "$3"  Free: "$4"  Use%: "$5}'

# Running Processes Count
echo ""
echo "⚙️  Running Processes: $(ps aux | wc -l)"

# Uptime
echo ""
echo "⏱️  System Uptime: $(uptime -p)"

echo ""
echo "=============================="
echo "   Report saved to logs/"
echo "=============================="

# Save to log file
mkdir -p ../logs
echo "Report generated at $(date)" >> ../logs/health-report.log