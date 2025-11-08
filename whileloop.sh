#!/bin/bash

count=1
while [ $count -le 100 ]; do
  echo "Count is $count"
  ((count +=2))
done
