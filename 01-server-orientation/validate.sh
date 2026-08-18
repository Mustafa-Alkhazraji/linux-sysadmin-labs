#!/bin/bash
EVIDENCE_FILE="/home/vagrant/evidence.txt"
EXPECTED_FLAG="FLAG{sysadmin_first_step_completed}"

echo "🔍 Checking Lab 01 Evidence..."

if [ -f "$EVIDENCE_FILE" ]; then
    USER_FLAG=$(cat "$EVIDENCE_FILE")
    if [ "$USER_FLAG" == "$EXPECTED_FLAG" ]; then
        echo "✅ SUCCESS: Lab 01 Completed successfully!"
        exit 0
    else
        echo "❌ ERROR: The flag in evidence.txt is incorrect. Try again!"
        exit 1
    fi
else
    echo "❌ ERROR: evidence.txt not found in /home/vagrant/. Did you create it?"
    exit 1
fi
