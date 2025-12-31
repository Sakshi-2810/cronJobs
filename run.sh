#!/bin/sh
while true; do
  echo "--- Starting URL triggers at $(date) ---"

  # Trigger URLs (Sequential)
  curl -s -o /dev/null -w "JobCard Status: %{http_code}\n" https://jobcard-l7c6.onrender.com/jobcard/index.html
  curl -s -o /dev/null -w "Inventory Status: %{http_code}\n" https://inventory-dw1f.onrender.com/

  echo "Execution finished. Sleeping for 5 minutes..."
  sleep 300
done
