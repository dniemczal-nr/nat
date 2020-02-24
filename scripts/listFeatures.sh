#!/bin/bash
#find . -name "*.feature" | grep -v old | cut -f5- -d"/"
#FIND_GREP="$(find . -name "*.feature" | grep -v old | grep -v NotReady)" 
if [ -z $1 ]; then
find . -name "*.feature" | grep -v old | grep -v NotReady | sed -n -e 's/^.*features//p'
else
find . -name "*.feature" | grep -v old | grep -v NotReady | grep $1 | sed -n -e 's/^.*features//p'
fi
