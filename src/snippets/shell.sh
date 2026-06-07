#!/bin/bash

# check disk usage
threshold=90

for dir in /var/log /home; do
  usage=$(df -h "$dir" | tail -1 | awk '{print $5}' | tr -d '%')
  if [ "$usage" -gt "$threshold" ]; then
    echo "WARNING: $dir is at ${usage}%"
  fi
done
