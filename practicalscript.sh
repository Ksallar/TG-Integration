#!/bin/bash

echo "Listing all .log files in /var/log:"
for file in /var/log/*.log; do
  echo "Found log: $file"
done
