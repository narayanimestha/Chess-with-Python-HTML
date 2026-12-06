#!/usr/bin/env bash

set -euo pipefail

read -rp "Enter Principal amount: " principal
read -rp "Enter Rate of interest (% per year): " rate
read -rp "Enter Time period (in years): " time

interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {
  if (p < 0 || r < 0 || t < 0) {
    exit 1
  }
  printf "%.2f", (p * r * t) / 100
}') || {
  echo "Error: Principal, rate, and time must be non-negative numbers." >&2
  exit 1
}

total=$(awk -v p="$principal" -v i="$interest" 'BEGIN {
  printf "%.2f", p + i
}')

echo "Simple Interest: $interest"
echo "Total Amount (Principal + Interest): $total"
