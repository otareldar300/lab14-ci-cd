#!/bin/bash
REPORT="reports/pipeline-report.txt"
echo "CI/CD Pipeline Report" > "$REPORT"
echo "Date: $(date)" >> "$REPORT"
python3 tests/test_main.py >> "$REPORT" 2>&1
if [ $? -eq 0 ]; then
    echo "Status: SUCCESS" >> "$REPORT"
else
    echo "Status: FAILED" >> "$REPORT"
fi
cat "$REPORT"
