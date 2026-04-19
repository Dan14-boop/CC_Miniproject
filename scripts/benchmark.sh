#!/bin/bash
set -e

echo "========================================"
echo "  Cloud Cost Optimization - Benchmark"
echo "========================================"
echo ""

echo "--- Live Container Stats ---"
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}"
echo ""

echo "--- Container Count ---"
RUNNING=$(docker ps --format "{{.Names}}" | wc -l | tr -d ' ')
echo "Running containers: $RUNNING"
echo ""

echo "--- Startup Time Test ---"
START=$(date +%s%3N)
docker compose restart web-app > /dev/null 2>&1
sleep 5
END=$(date +%s%3N)
ELAPSED=$((END - START))
echo "Restart time: ${ELAPSED}ms"
echo ""

echo "--- Comparison vs VM Baseline ---"
printf "%-30s %-20s %-20s\n" "Metric" "VM Baseline" "Docker"
printf "%-30s %-20s %-20s\n" "Avg CPU Utilization" "~78%" "See above"
printf "%-30s %-20s %-20s\n" "Peak RAM Usage" "~82%" "See above"
printf "%-30s %-20s %-20s\n" "Monthly Cost (AWS)" "\$1,240" "\$744 projected"
printf "%-30s %-20s %-20s\n" "Startup Time" "4,200ms" "${ELAPSED}ms"
printf "%-30s %-20s %-20s\n" "Density" "4 VMs" "${RUNNING} containers"
echo ""
echo "Full time-series: http://localhost:3000"