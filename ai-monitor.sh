#!/bin/bash

echo "🔍 Scanning system logs for errors..."

# Grab the last 5 lines of our log file
LOG_DATA=$(tail -n 5 ~/system_errors.log)

echo "🧠 Error detected! Sending to local AI for analysis..."
echo "---------------------------------------------------"

# Send the logs to Gemma using our custom command
ai "Act as a Senior DevOps Engineer. Analyze this server log snippet. Give me a 1-sentence explanation of the risk, and a 1-sentence recommendation on how to fix it. Here is the log: $LOG_DATA"

echo "---------------------------------------------------"
echo "✅ Analysis complete."
