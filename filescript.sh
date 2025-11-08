#!/bin/bash

file="example.txt"

# Check if file exists
if [ -f $file ]; then
  echo "$file exists"
else
  echo "$file does not exist"
fi
