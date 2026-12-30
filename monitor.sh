#!/bin/bash
cd "$(dirname "$0")"
for job in jobs/*.sh; do
   output=$(bash "$job")
   if [ $? -eq 0 ]; then
      echo "$job: SUCCESS"
   elif echo "$output" | grep -q "network"; then
      echo "$job: network error , retrying"
      if bash "$job" > /dev/null; then 
        echo "$job:  RECOVERED"
      else
        echo "$job: FAILED after retry - ALERT"
      fi
   else 
      echo "$job: FAILED - ALERT ($output)"
   fi
done
