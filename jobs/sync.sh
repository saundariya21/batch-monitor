if [ ! -f /tmp/sync.flag ]; then
   touch /tmp/sync.flag
   echo "ERROR: network timeout" 
   exit 1
fi
rm /tmp/sync.flag
echo "SUCCESS: sync completed"
