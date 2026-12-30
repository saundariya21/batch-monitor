#!/bin/bash
cd "$(dirname "$0")"
mkdir -p reports
file="reports/incident_$(date +%F_%H%M%S).txt"
result=$(./monitor.sh)
{
  echo "Incident Report - $(date)"
  echo "$result"
  echo "---"
  echo "Success: $(echo "$result" | grep -c SUCCESS)"
  echo "Recovered: $(echo "$result" | grep -c RECOVERED)"
  echo "Alerts: $(echo "$result" | grep -c ALERT)"
} > "$file"
cat "$file"
