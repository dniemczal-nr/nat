#!/bin/bash

LOG="$1"
MINUTES=10
PATTERN="WARN  ProcessingNodeSwiftMTLinkingController:32 - 24x7 Swift MT Linking Job cannot be started, waiting for processing node registration"

DATA_START=$(date -d "-$MINUTES min" "+%s")

awk -v start="$DATA_START" -v pat="$PATTERN" '
BEGIN {
    split("Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec", months_arr, " ")
    for(i=1;i<=12;i++) MM[months_arr[i]]=sprintf("%02d",i)
}
$0 ~ pat {
    if (match($0, /^[0-9]{2}-[A-Za-z]{3}-[0-9]{4} [0-9]{2}:[0-9]{2}:[0-9]{2},/)) {
        d = substr($0,1,2)
        m2 = substr($0,4,3)
        y = substr($0,8,4)
        H = substr($0,13,2)
        M = substr($0,16,2)
        S = substr($0,19,2)
        ts = sprintf("%s %s %s %s %s %s", y, MM[m2], d, H, M, S)
        epoch = mktime(ts)
        if (epoch >= start) {
            count++
        }
    }
}
END { print count+0 }
' "$LOG"