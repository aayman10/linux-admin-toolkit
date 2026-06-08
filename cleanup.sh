#!/usr/bin/env bash

if find ./test_logs -type f -mtime +7 | grep -q .; then
    find ./test_logs -type f -mtime +7 -delete
    echo "Old logs removed"
else
    echo "No old logs found"
fi  
