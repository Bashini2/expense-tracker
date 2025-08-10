#!/usr/bin/env bash
DATA_FILE="$(dirname "$0")/../data/expenses.csv"

if [ ! -f "$DATA_FILE" ]; then
  echo "No expenses recorded yet."
  exit 0
fi

# Skip the header line and sum the amounts
TOTAL=$(tail -n +2 "$DATA_FILE" | awk -F',' '{sum += $2} END {print sum}')

echo "Total expenses: $TOTAL"
