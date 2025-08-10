#!/usr/bin/env bash
DATA_FILE="$(dirname "$0")/../data/expenses.csv"

# Check if the data file exists
if [ ! -f "$DATA_FILE" ]; then
  echo "No expenses found. Add some expenses first."
  exit 1
fi

echo "---- Expense Records ----"
cat "$DATA_FILE"
