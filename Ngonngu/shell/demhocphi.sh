#!/bin/bash

FILE="$HOME/tuyen_2400234_bai2/data/khoahoc2.csv"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file $FILE"
    exit 1
fi

count=$(awk -F',' 'NR > 1 {
    val = $4
    gsub(/[^0-9]/, "", val)
    if (val + 0 > 1000000) count++
} END { print count + 0 }' "$FILE")

echo "So khoa hoc co hoc phi > 1.000.000 VND: $count"
