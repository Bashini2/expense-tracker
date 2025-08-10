#!/usr/bin/env bash

# Path to the CSV file
DATA_FILE="$(dirname "$0")/../data/expenses.csv"

# Create the CSV file with header if it doesn't exist
if [ ! -f "$DATA_FILE" ]; then
  echo "date,amount,description" > "$DATA_FILE"
fi

# Check if at least 2 arguments are given (DATE and AMOUNT)
if [ $# -lt 2 ]; then
  echo "Usage: $0 DATE(YYYY-MM-DD) AMOUNT [DESCRIPTION]"
  exit 1
fi

DATE="$1"
AMOUNT="$2"
DESCRIPTION="${3:-}"

# Append expense to the CSV file
echo "$DATE,$AMOUNT,$DESCRIPTION" >> "$DATA_FILE"
echo "Expense added successfully."

